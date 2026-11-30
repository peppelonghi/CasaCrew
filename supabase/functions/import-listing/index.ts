// Casa Crew — Edge Function `import-listing`.
//
// POST /functions/v1/import-listing
//   { "url": "https://platinum.remax.it/..." }
//
// Restituisce il JSON compatibile con `ScrapedListingDto`.

const MAX_HTML_BYTES = 2 * 1024 * 1024; // 2 MB
const MAX_REDIRECTS = 5;
const MAX_IMAGE_SIDE_PX = 8000;
const MAX_IMAGE_PIXELS = 16_000_000;
const HEADER_PROBE_BYTES = 65536;

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

function jsonResponse(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

function isAllowedRemaxHost(hostname: string): boolean {
  const lower = hostname.toLowerCase();
  return lower === "remax.it" || lower.endsWith(".remax.it");
}

async function fetchHtmlSafely(startUri: URL): Promise<string> {
  let current = startUri;
  for (let hop = 0; hop <= MAX_REDIRECTS; hop++) {
    const res = await fetch(current.toString(), {
      redirect: "manual",
      headers: {
        Accept:
          "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8",
        "Accept-Language": "it-IT,it;q=0.9,en;q=0.8",
        "User-Agent":
          "Mozilla/5.0 (Linux; Android 15) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36",
      },
    });

    if (res.status >= 300 && res.status < 400) {
      const location = res.headers.get("location");
      if (!location) throw new Error("Redirect senza destinazione.");
      const nextUrl = new URL(location, current);
      if (
        (nextUrl.protocol !== "http:" && nextUrl.protocol !== "https:") ||
        !isAllowedRemaxHost(nextUrl.hostname)
      ) {
        throw new Error(`Redirect verso host non ammesso: ${nextUrl.hostname}`);
      }
      current = nextUrl;
      continue;
    }

    if (!res.ok) {
      throw new Error(`Errore dal portale RE/MAX (${res.status}).`);
    }

    const reader = res.body?.getReader();
    if (!reader) return await res.text();

    const chunks: Uint8Array[] = [];
    let total = 0;
    while (true) {
      const { done, value } = await reader.read();
      if (done) break;
      total += value.byteLength;
      if (total > MAX_HTML_BYTES) {
        await reader.cancel();
        throw new Error("Pagina annuncio superiore al limite di 2 MB.");
      }
      chunks.push(value);
    }

    const merged = new Uint8Array(total);
    let offset = 0;
    for (const c of chunks) {
      merged.set(c, offset);
      offset += c.byteLength;
    }
    return new TextDecoder().decode(merged);
  }
  throw new Error("Troppi redirect dal portale RE/MAX.");
}

function humanizeSlug(slug: string): string {
  return slug
    .split("-")
    .filter((w) => w.length > 0)
    .map((w) => w[0].toUpperCase() + w.slice(1))
    .join(" ");
}

type ListingContract = "sale" | "rent";
type PricePeriod = "none" | "month" | "week" | "day";

function parseUrlSlug(uri: URL) {
  const segments = uri.pathname.split("/").filter((s) => s.length > 0);
  let contract: ListingContract = "sale";
  let title = "";
  let city = "";
  let area = "";
  let referenceCode = "";

  if (segments.length >= 1) {
    const first = segments[0].toLowerCase();
    if (first.startsWith("affitto-")) {
      contract = "rent";
      title = humanizeSlug(first.slice("affitto-".length));
    } else if (first.startsWith("vendita-")) {
      contract = "sale";
      title = humanizeSlug(first.slice("vendita-".length));
    }
  }
  if (segments.length >= 2) city = humanizeSlug(segments[1]);
  if (segments.length >= 3) {
    const third = segments[2];
    const m = third.match(/^(.*?)-(\d{5,}-\d+)$/);
    if (m) {
      area = humanizeSlug(m[1]);
      referenceCode = m[2];
    } else {
      area = humanizeSlug(third);
    }
  }
  return { contract, title, city, area, referenceCode };
}

function decodeHtmlEntities(input: string): string {
  return input
    .replaceAll("&amp;", "&")
    .replaceAll("&quot;", '"')
    .replaceAll("&#39;", "'")
    .replaceAll("&apos;", "'")
    .replaceAll("&lt;", "<")
    .replaceAll("&gt;", ">")
    .replaceAll("&nbsp;", " ");
}

function extractMetaTags(html: string): Record<string, string> {
  const result: Record<string, string> = {};
  const regex =
    /<meta\s+[^>]*?(?:property|name)=["']([^"']+)["'][^>]*?content=["']([^"']*)["'][^>]*>/gi;
  for (const m of html.matchAll(regex)) {
    const key = m[1]?.toLowerCase();
    const val = m[2]?.trim();
    if (key && val) result[key] = decodeHtmlEntities(val);
  }
  return result;
}

function isListingJsonLd(obj: unknown): obj is Record<string, unknown> {
  if (!obj || typeof obj !== "object" || Array.isArray(obj)) return false;
  const rec = obj as Record<string, unknown>;
  const type = String(rec["@type"] ?? "");
  if (type === "Organization" || type === "BreadcrumbList") return false;
  return (
    "offers" in rec ||
    "address" in rec ||
    type.includes("Residence") ||
    type.includes("Listing")
  );
}

function extractJsonLd(html: string): Record<string, unknown> | null {
  const regex =
    /<script[^>]*type=["']application\/ld\+json["'][^>]*>([\s\S]*?)<\/script>/gi;
  let fallback: Record<string, unknown> | null = null;
  for (const m of html.matchAll(regex)) {
    const raw = m[1]?.trim();
    if (!raw) continue;
    try {
      const decoded = JSON.parse(raw);
      if (isListingJsonLd(decoded)) {
        return decoded;
      }
      if (decoded && typeof decoded === "object" && !Array.isArray(decoded)) {
        fallback ??= decoded as Record<string, unknown>;
      }
      if (Array.isArray(decoded)) {
        const match = decoded.find(isListingJsonLd);
        if (match) return match as Record<string, unknown>;
        if (!fallback && decoded[0] && typeof decoded[0] === "object") {
          fallback = decoded[0] as Record<string, unknown>;
        }
      }
    } catch {
      // Ignore malformed JSON-LD blocks.
    }
  }
  return fallback;
}

function collectCoverCandidates(
  html: string,
  jsonLd: Record<string, unknown> | null,
  meta: Record<string, string>,
): string[] {
  const rawList: string[] = [];
  const addUrl = (val: unknown) => {
    if (typeof val === "string" && val.startsWith("http")) {
      rawList.push(val.trim());
    }
  };

  // Cloudfront original URLs if present in HTML/JSON-LD
  for (const m of html.matchAll(
    /https:\/\/[a-z0-9.-]*cloudfront\.net\/properties\/[^\s"'<>)]+/gi,
  )) {
    addUrl(m[0]);
  }

  const img = jsonLd?.image;
  if (typeof img === "string") addUrl(img);
  else if (Array.isArray(img)) img.forEach(addUrl);
  else if (img && typeof img === "object") {
    addUrl((img as Record<string, unknown>).url);
  }

  addUrl(meta["og:image"]);
  addUrl(meta["twitter:image"]);

  // Deduplicate keeping priority: cloudfront/properties first
  const unique = Array.from(new Set(rawList));
  unique.sort((a, b) => {
    const aOrig = a.includes("cloudfront.net/properties/") ? 0 : 1;
    const bOrig = b.includes("cloudfront.net/properties/") ? 0 : 1;
    return aOrig - bOrig;
  });
  return unique.slice(0, 4);
}

function readImageDimensions(
  bytes: Uint8Array,
): { width: number; height: number } | null {
  if (bytes.length < 24) return null;
  const view = new DataView(bytes.buffer, bytes.byteOffset, bytes.byteLength);

  // PNG: 89 50 4E 47
  if (
    bytes[0] === 0x89 &&
    bytes[1] === 0x50 &&
    bytes[2] === 0x4e &&
    bytes[3] === 0x47
  ) {
    return { width: view.getUint32(16, false), height: view.getUint32(20, false) };
  }

  // JPEG: FF D8
  if (bytes[0] === 0xff && bytes[1] === 0xd8) {
    let i = 2;
    while (i + 9 < bytes.length) {
      if (bytes[i] !== 0xff) {
        i++;
        continue;
      }
      const marker = bytes[i + 1];
      if (marker === 0xc0 || marker === 0xc1 || marker === 0xc2) {
        return {
          height: view.getUint16(i + 5, false),
          width: view.getUint16(i + 7, false),
        };
      }
      if (marker === 0xd9 || marker === 0xda) break;
      const len = view.getUint16(i + 2, false);
      if (len < 2) break;
      i += 2 + len;
    }
  }

  // WebP: RIFF....WEBP
  if (
    bytes[0] === 0x52 &&
    bytes[1] === 0x49 &&
    bytes[2] === 0x46 &&
    bytes[3] === 0x46 &&
    bytes[8] === 0x57 &&
    bytes[9] === 0x45 &&
    bytes[10] === 0x42 &&
    bytes[11] === 0x50
  ) {
    if (bytes[12] === 0x56 && bytes[13] === 0x50 && bytes[14] === 0x38) {
      if (bytes[15] === 0x58 && bytes.length >= 30) {
        const w = 1 + (bytes[24] | (bytes[25] << 8) | (bytes[26] << 16));
        const h = 1 + (bytes[27] | (bytes[28] << 8) | (bytes[29] << 16));
        return { width: w, height: h };
      }
      if (bytes[15] === 0x20 && bytes.length >= 30) {
        return {
          width: view.getUint16(26, true) & 0x3fff,
          height: view.getUint16(28, true) & 0x3fff,
        };
      }
    }
  }

  return null;
}

async function pickBestCoverSequential(
  candidates: string[],
): Promise<string | null> {
  for (const url of candidates) {
    try {
      const res = await fetch(url, {
        headers: { Range: `bytes=0-${HEADER_PROBE_BYTES - 1}` },
      });
      if (!res.ok) continue;

      const reader = res.body?.getReader();
      if (!reader) continue;

      const chunks: Uint8Array[] = [];
      let total = 0;
      while (total < HEADER_PROBE_BYTES) {
        const { done, value } = await reader.read();
        if (done) break;
        chunks.push(value);
        total += value.byteLength;
      }
      await reader.cancel().catch(() => {});

      const bytes = new Uint8Array(total);
      let offset = 0;
      for (const c of chunks) {
        bytes.set(c, offset);
        offset += c.byteLength;
      }

      const dims = readImageDimensions(bytes);
      if (!dims) continue;
      if (
        dims.width <= 0 ||
        dims.height <= 0 ||
        dims.width > MAX_IMAGE_SIDE_PX ||
        dims.height > MAX_IMAGE_SIDE_PX ||
        dims.width * dims.height > MAX_IMAGE_PIXELS
      ) {
        continue;
      }
      return url;
    } catch {
      // Try next candidate
    }
  }
  return candidates[0] ?? null;
}

function firstNonEmpty(candidates: Array<string | undefined | null>): string {
  for (const c of candidates) {
    if (c && c.trim().length > 0) return c.trim();
  }
  return "";
}

function extractDigits(html: string, regex: RegExp): string {
  const m = html.match(regex);
  return m?.[1] ? m[1].replace(/[^\d]/g, "") : "";
}

async function parseRemaxHtml(uri: URL, html: string) {
  const warnings: string[] = [];
  const jsonLd = extractJsonLd(html);
  const meta = extractMetaTags(html);
  const slug = parseUrlSlug(uri);

  const addr = (jsonLd?.address as Record<string, unknown> | undefined) ?? {};
  const offers = (jsonLd?.offers as Record<string, unknown> | undefined) ?? {};
  const floorSize =
    (jsonLd?.floorSize as Record<string, unknown> | undefined) ?? {};

  const contract: ListingContract = uri.pathname.toLowerCase().includes("affitto")
    ? "rent"
    : slug.contract;

  const htmlTitleMatch = html.match(/<title>([\s\S]*?)<\/title>/i);
  const htmlTitle = htmlTitleMatch?.[1]
    ? decodeHtmlEntities(htmlTitleMatch[1])
        .split(/\s*[|\-·]\s*RE\/?MAX/i)[0]
        .trim()
    : "";

  const title = firstNonEmpty([
    jsonLd?.name as string | undefined,
    jsonLd?.headline as string | undefined,
    meta["og:title"],
    htmlTitle,
    slug.title,
  ]);
  const city = firstNonEmpty([
    addr.addressLocality as string | undefined,
    slug.city,
  ]);
  const area = firstNonEmpty([
    addr.streetAddress as string | undefined,
    slug.area,
  ]);
  const price = firstNonEmpty([
    offers.price != null ? String(offers.price).replace(/[^\d]/g, "") : "",
    extractDigits(html, /"price"\s*:\s*"?(\d[\d.]*)"?/),
    extractDigits(html, /(\d[\d.]{2,})\s*€/),
    extractDigits(html, /€\s*(\d[\d.,]+)/),
  ]);
  const pricePeriod: PricePeriod = contract === "rent" ? "month" : "none";
  const sqm = firstNonEmpty([
    floorSize.value != null
      ? String(floorSize.value).replace(/[^\d]/g, "")
      : "",
    extractDigits(html, /(\d{2,5})\s*(?:m²|mq|m2)/i),
  ]);
  const rooms = firstNonEmpty([
    jsonLd?.numberOfRooms != null
      ? String(jsonLd.numberOfRooms).replace(/[^\d]/g, "")
      : "",
    extractDigits(html, /(\d{1,2})\s*(?:locali|vani)/i),
  ]);
  const baths = firstNonEmpty([
    jsonLd?.numberOfBathroomsTotal != null
      ? String(jsonLd.numberOfBathroomsTotal).replace(/[^\d]/g, "")
      : "",
    extractDigits(html, /(\d{1,2})\s*bagn[oi]/i),
  ]);
  const energyJsonMatch = html.match(
    /classe\s+energetica["']?\s*,\s*["']value["']\s*:\s*["']([A-G][0-4]?)["']/i,
  );
  const energyMatch = html.match(
    /classe\s+energetica\s*[:\-]?\s*([A-G][0-4]?)\b/i,
  );
  const energyClass = (energyJsonMatch?.[1] ?? energyMatch?.[1] ?? "").toUpperCase();

  const refMatch = html.match(/(?:rif\.?|codice)\s*[:\-]?\s*([A-Z0-9\-]{4,})/i);
  const referenceCode = firstNonEmpty([
    jsonLd?.sku as string | undefined,
    jsonLd?.identifier as string | undefined,
    refMatch?.[1],
    slug.referenceCode,
  ]);

  const candidates = collectCoverCandidates(html, jsonLd, meta);
  const coverImageUrl = await pickBestCoverSequential(candidates);

  if (!title) warnings.push("missing_title");
  if (!city) warnings.push("missing_city");
  if (!price) warnings.push("missing_price");
  if (!sqm) warnings.push("missing_sqm");
  if (!coverImageUrl) warnings.push("missing_cover_image");

  return {
    sourceUrl: uri.toString(),
    title,
    contract,
    city,
    area,
    sqm,
    rooms,
    baths,
    price,
    pricePeriod,
    energyClass,
    referenceCode,
    coverImageUrl,
    scrapedAt: new Date().toISOString(),
    warnings,
  };
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }
  if (req.method !== "POST") {
    return jsonResponse({ code: "method_not_allowed" }, 405);
  }

  try {
    const body = await req.json().catch(() => ({}));
    const rawUrl = typeof body?.url === "string" ? body.url.trim() : "";
    let uri: URL;
    try {
      uri = new URL(rawUrl);
    } catch {
      return jsonResponse({ code: "invalid_url" }, 400);
    }
    if (
      (uri.protocol !== "http:" && uri.protocol !== "https:") ||
      !isAllowedRemaxHost(uri.hostname)
    ) {
      return jsonResponse({ code: "unsupported_portal" }, 400);
    }

    const html = await fetchHtmlSafely(uri);
    const dto = await parseRemaxHtml(uri, html);
    return jsonResponse(dto, 200);
  } catch (err) {
    const message = err instanceof Error ? err.message : "";
    const code = message.startsWith("Redirect verso host")
      ? "unsupported_portal"
      : "fetch_failed";
    return jsonResponse({ code }, 502);
  }
});
