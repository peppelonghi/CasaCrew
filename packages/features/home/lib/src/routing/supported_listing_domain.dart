/// Domini supportati dall'importazione automatica annunci.
enum SupportedListingDomain {
  remax('remax.it');

  const SupportedListingDomain(this.host);
  final String host;

  bool matches(String candidateHost) {
    final lower = candidateHost.toLowerCase();
    return lower == host || lower.endsWith('.$host');
  }

  static SupportedListingDomain? fromUri(Uri uri) {
    if (!uri.hasScheme || uri.host.isEmpty) return null;
    for (final domain in values) {
      if (domain.matches(uri.host)) return domain;
    }
    return null;
  }
}

/// Estrae il primo URL `http`/`https` di un annuncio supportato da un testo o
/// link condiviso.
String? extractSharedHttpUrl(String? raw) {
  final match = raw == null ? null : RegExp(r'https?://\S+').firstMatch(raw);
  if (match == null) return null;
  final url = match.group(0)!.replaceFirst(RegExp(r'[),.;]+$'), '');
  final parsed = Uri.tryParse(url);
  return parsed != null && SupportedListingDomain.fromUri(parsed) != null
      ? url
      : null;
}
