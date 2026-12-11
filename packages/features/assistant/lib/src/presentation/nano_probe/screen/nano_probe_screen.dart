import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:flutter/material.dart';

import 'package:casacrew_on_device_ai/casacrew_on_device_ai.dart';
import '../nano_prompts.dart';
import '../event/nano_probe_event.dart';
import '../uimodel/nano_probe_state.dart';
import '../viewmodel/nano_probe_viewmodel.dart';

/// «Prova Gemini Nano» (solo debug): testi fissi in italiano, come il resto
/// della feature debug.
///
/// In cima il verdetto su Nano, poi tre schede: «Testi immobile» (i 9 testi
/// di `write-property-text`: Nano, modello e cloud a confronto), «Post
/// argomento» (`write-topic-post`: Nano e cloud) e «Frasi» (cosa capisce
/// Platinotto).
class NanoProbeScreen
    extends
        BaseScreen<NanoProbeViewModel, UiState<NanoProbeData>, NanoProbeIntent> {
  NanoProbeScreen({super.key, required NanoProbeViewModel viewModel})
    : super(
        viewModel: viewModel,
        screenPadding: EdgeInsets.zero,
        backgroundBuilder: (_, child) => CrewBackdrop(child: child),
        appBarBuilder: (_, _, vm) => CrewAppBar(
          title: 'Prova Gemini Nano',
          leadingIcon: Icons.chevron_left,
          leadingSemanticLabel: 'Indietro',
          onLeadingPressed: () => vm.dispatch(const NanoProbeBackRequested()),
        ),
        compactBuilder: (_, state, vm, _) => _Content(
          data: state.data ?? const NanoProbeData(),
          onIntent: vm.dispatch,
        ),
      );
}

const _gap = SizedBox(height: CasacrewSpacing.kCasacrewSpacingS);
const _bigGap = SizedBox(height: CasacrewSpacing.kCasacrewSpacingM);

class _Content extends StatelessWidget {
  const _Content({required this.data, required this.onIntent});

  final NanoProbeData data;
  final ValueChanged<NanoProbeIntent> onIntent;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      children: [
        _Verdict(data: data, onIntent: onIntent),
        _bigGap,
        CrewSegmentedControl<NanoProbeTab>(
          options: const [
            CrewOptionItem(value: NanoProbeTab.post, label: 'Testi immobile'),
            CrewOptionItem(
              value: NanoProbeTab.topicPost,
              label: 'Post argomento',
            ),
            CrewOptionItem(value: NanoProbeTab.sentences, label: 'Frasi'),
          ],
          selected: data.tab,
          onChanged: (tab) => onIntent(NanoTabChanged(tab)),
        ),
        _bigGap,
        switch (data.tab) {
          NanoProbeTab.post => _PostTab(data: data, onIntent: onIntent),
          NanoProbeTab.topicPost => _TopicPostTab(
            data: data,
            onIntent: onIntent,
          ),
          NanoProbeTab.sentences => _SentencesTab(data: data, onIntent: onIntent),
        },
      ],
    );
  }
}

/// Il verdetto su Nano, in una frase.
class _Verdict extends StatelessWidget {
  const _Verdict({required this.data, required this.onIntent});

  final NanoProbeData data;
  final ValueChanged<NanoProbeIntent> onIntent;

  @override
  Widget build(BuildContext context) {
    final (icon, title) = data.download?.isRunning == true
        ? (Icons.downloading_rounded, 'Sto scaricando Gemini Nano…')
        : switch (data.status) {
      null => (Icons.hourglass_empty_rounded, 'Controllo Gemini Nano…'),
      OnDeviceStatus.available => (
        Icons.check_circle_outline,
        'Gemini Nano pronto su questo telefono',
      ),
      OnDeviceStatus.downloadable => (
        Icons.download_rounded,
        'Gemini Nano da scaricare',
      ),
      OnDeviceStatus.downloading => (
        Icons.downloading_rounded,
        'Gemini Nano in download (lo gestisce Android): premi «Aggiorna stato»',
      ),
      OnDeviceStatus.unavailable || OnDeviceStatus.unsupported => (
        Icons.block_rounded,
        'Gemini Nano non disponibile: ${data.nanoUnavailableReason}',
      ),
    };
    return CrewGlass(
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
              Expanded(child: CrewText.titleMedium(title)),
            ],
          ),
          _gap,
          CrewText.bodySmall(data.device?.label ?? '…'),
          if (data.download case final download?) ...[
            _gap,
            _DownloadLine(download: download),
          ],
          _gap,
          Wrap(
            spacing: CasacrewSpacing.kCasacrewSpacingS,
            runSpacing: CasacrewSpacing.kCasacrewSpacingS,
            children: [
              if (data.status == OnDeviceStatus.downloadable &&
                  data.download?.isRunning != true)
                CrewButton(
                  label: 'Scarica Gemini Nano',
                  icon: Icons.download_rounded,
                  onPressed: () => onIntent(const NanoDownloadRequested()),
                ),
              CrewButton(
                label: 'Aggiorna stato',
                icon: Icons.refresh_rounded,
                style: CrewButtonStyle.secondary,
                loading: data.isCheckingStatus,
                onPressed: () => onIntent(const NanoStatusRefreshRequested()),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Come va il download: fase, MB e ora dell'ultimo aggiornamento (se resta
/// ferma a lungo, il download è bloccato).
class _DownloadLine extends StatelessWidget {
  const _DownloadLine({required this.download});

  final NanoDownload download;

  static String _time(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:'
      '${t.minute.toString().padLeft(2, '0')}:'
      '${t.second.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final mb = (download.bytes / (1024 * 1024)).toStringAsFixed(1);
    final seconds = download.updatedAt.difference(download.startedAt).inSeconds;
    final (icon, text) = switch (download.phase) {
      OnDeviceDownloadPhase.started => (
        Icons.downloading_rounded,
        'Download avviato alle ${_time(download.startedAt)}, in attesa dei primi dati…',
      ),
      OnDeviceDownloadPhase.progress => (
        Icons.downloading_rounded,
        'Download in corso: $mb MB · ultimo aggiornamento alle '
            '${_time(download.updatedAt)}',
      ),
      OnDeviceDownloadPhase.completed => (
        Icons.check_circle_outline,
        'Download completato: $mb MB in $seconds s',
      ),
      OnDeviceDownloadPhase.failed => (
        Icons.error_outline_rounded,
        'Download non riuscito: ${download.error ?? 'errore sconosciuto'}',
      ),
    };
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
        Expanded(child: CrewText.bodyMedium(text)),
      ],
    );
  }
}

/// Il tono, uguale in tutte le schede.
class _ToneControl extends StatelessWidget {
  const _ToneControl({required this.data, required this.onIntent});

  final NanoProbeData data;
  final ValueChanged<NanoProbeIntent> onIntent;

  @override
  Widget build(BuildContext context) => CrewSegmentedControl<Character>(
    semanticLabel: 'Tono',
    options: const [
      CrewOptionItem(value: Character.precise, label: 'Preciso'),
      CrewOptionItem(value: Character.empathetic, label: 'Empatico'),
      CrewOptionItem(value: Character.brilliant, label: 'Brillante'),
    ],
    selected: data.tone,
    onChanged: (tone) => onIntent(NanoToneChanged(tone)),
  );
}

/// I nomi delle attività (testi fissi, come il resto della prova).
String _kindLabel(CrewTaskKind kind) => switch (kind) {
  CrewTaskKind.listing => 'Annuncio',
  CrewTaskKind.socialPost => 'Didascalia della grafica',
  CrewTaskKind.reelScript => 'Copione reel',
  CrewTaskKind.firstReply => 'Prima risposta al cliente',
  CrewTaskKind.afterVisit => 'Messaggio dopo la visita',
  CrewTaskKind.priceRequest => 'Risposta sul prezzo',
  CrewTaskKind.visitSheet => 'Scheda visita',
  CrewTaskKind.pitch => 'Presentazione a voce',
  CrewTaskKind.buyerQuestions => 'Domande all\'acquirente',
};

/// Scheda «Testi immobile»: lo stesso testo scritto da Nano, dal modello e
/// dal cloud.
class _PostTab extends StatelessWidget {
  const _PostTab({required this.data, required this.onIntent});

  final NanoProbeData data;
  final ValueChanged<NanoProbeIntent> onIntent;

  static String _label(NanoSource source) => switch (source) {
    NanoSource.nano => 'Gemini Nano (sul telefono)',
    NanoSource.template => 'Modello (frasi fisse)',
    NanoSource.cloud => 'Gemini cloud (write-property-text)',
  };

  @override
  Widget build(BuildContext context) {
    final property = data.property;
    if (property == null) {
      return const CrewText.bodyMedium(
        'Nessuna bozza immobile: creane una nello Studio.',
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const CrewText.bodySmall(
          'Lo stesso testo scritto in tre modi, a parità di dati.',
        ),
        _gap,
        const CrewText.labelLarge('Attività'),
        _gap,
        CrewListPanel(
          children: [
            for (final kind in CrewTaskKind.values)
              CrewListRow(
                title: _kindLabel(kind),
                trailing: kind == data.kind
                    ? const Icon(Icons.check_rounded)
                    : null,
                showChevron: false,
                onTap: () => onIntent(NanoTaskChanged(kind)),
              ),
          ],
        ),
        if (data.kind.needsClient) ...[
          _gap,
          CrewTextField(
            label: 'Nome del cliente',
            hintText: 'Es. Sig.ra Russo',
            onChanged: (name) => onIntent(NanoClientNameChanged(name)),
          ),
        ],
        _gap,
        const CrewText.labelLarge('Immobile'),
        _gap,
        CrewListPanel(
          children: [
            for (var i = 0; i < data.properties.length; i++)
              CrewListRow(
                title: data.properties[i].property.title,
                subtitle: data.properties[i].property.city,
                trailing: i == data.selected
                    ? const Icon(Icons.check_rounded)
                    : null,
                showChevron: false,
                onTap: () => onIntent(NanoPropertySelected(i)),
              ),
          ],
        ),
        _gap,
        const CrewText.labelLarge('Tono'),
        _gap,
        _ToneControl(data: data, onIntent: onIntent),
        _gap,
        const CrewText.labelLarge('Dati inviati al modello'),
        _gap,
        CrewGlass(
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
          child: CrewText.bodySmall(
            '${NanoPrompts.facts(property.property)}\n'
            'Tono: ${NanoPrompts.toneLabel(data.tone)}',
          ),
        ),
        _bigGap,
        CrewButton(
          label: 'Genera il testo',
          size: CrewButtonSize.large,
          expand: true,
          loading: data.isWorking,
          onPressed: () => onIntent(const NanoPostRequested()),
        ),
        _bigGap,
        const CrewText.labelLarge('Confronto'),
        _gap,
        CrewListPanel(
          children: [
            for (final source in NanoSource.values)
              _SourceRow(
                label: _label(source),
                output: data.posts[source],
                unavailable: source == NanoSource.nano && !data.canUseNano
                    ? data.nanoUnavailableReason
                    : null,
                waiting: data.isWorking,
                hint: 'premi «Genera il testo»',
                expanded: data.expanded.contains(source),
                onTap: () => onIntent(NanoPostToggled(source)),
              ),
          ],
        ),
      ],
    );
  }
}

/// Una fonte nel confronto: tempo e lunghezza; toccata mostra il testo.
class _SourceRow extends StatelessWidget {
  const _SourceRow({
    required this.label,
    required this.output,
    required this.unavailable,
    required this.waiting,
    required this.hint,
    required this.expanded,
    required this.onTap,
  });

  final String label;
  final NanoPostOutput? output;
  final String? unavailable;
  final bool waiting;

  /// Cosa fare per avere il risultato, finché non c'è.
  final String hint;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final output = this.output;
    final subtitle = switch ((unavailable, output)) {
      (final reason?, _) => 'non disponibile: $reason',
      (_, null) => waiting ? 'in corso…' : hint,
      (_, final o?) => [
        '${(o.elapsed.inMilliseconds / 1000).toStringAsFixed(1)} s',
        '${o.text.length} caratteri',
        ?o.note,
      ].join(' · '),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CrewListRow(
          title: label,
          subtitle: subtitle,
          trailing: output == null || output.text.isEmpty
              ? null
              : Icon(expanded ? Icons.expand_less : Icons.expand_more),
          showChevron: false,
          onTap: output == null || output.text.isEmpty ? null : onTap,
        ),
        if (expanded && output != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              CasacrewSpacing.kCasacrewSpacingM,
              0,
              CasacrewSpacing.kCasacrewSpacingM,
              CasacrewSpacing.kCasacrewSpacingM,
            ),
            child: CrewText.bodyMedium(output.text),
          ),
      ],
    );
  }
}

/// Scheda «Post argomento»: lo stesso post su un argomento scritto da Nano e
/// dal cloud (`write-topic-post`).
class _TopicPostTab extends StatelessWidget {
  const _TopicPostTab({required this.data, required this.onIntent});

  final NanoProbeData data;
  final ValueChanged<NanoProbeIntent> onIntent;

  static const _sources = [NanoSource.nano, NanoSource.cloud];

  static String _label(NanoSource source) => switch (source) {
    NanoSource.nano => 'Gemini Nano (sul telefono)',
    NanoSource.template => 'Modello',
    NanoSource.cloud => 'Gemini cloud (write-topic-post)',
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const CrewText.bodySmall(
          'Titolo, testo e didascalia di un post su un argomento, come «Crea '
          'con l\'AI» in Contenuti social.',
        ),
        _gap,
        const CrewText.labelLarge('Argomento'),
        _gap,
        CrewSegmentedControl<DraftTopic>(
          semanticLabel: 'Argomento',
          options: const [
            CrewOptionItem(value: DraftTopic.curiosita, label: 'Curiosità'),
            CrewOptionItem(
              value: DraftTopic.consigliVendita,
              label: 'Vendere',
            ),
            CrewOptionItem(
              value: DraftTopic.consigliAcquisto,
              label: 'Acquistare',
            ),
          ],
          selected: data.topic,
          onChanged: (topic) => onIntent(NanoTopicChanged(topic)),
        ),
        _gap,
        CrewTextArea(
          label: 'Di cosa vuoi parlare',
          hintText: 'Es. tre errori da evitare quando vendi',
          onChanged: (brief) => onIntent(NanoBriefChanged(brief)),
        ),
        _gap,
        const CrewText.labelLarge('Tono'),
        _gap,
        _ToneControl(data: data, onIntent: onIntent),
        _bigGap,
        CrewButton(
          label: 'Genera il post',
          size: CrewButtonSize.large,
          expand: true,
          enabled: data.canWriteTopicPost,
          loading: data.isWorking,
          onPressed: data.canWriteTopicPost
              ? () => onIntent(const NanoTopicPostRequested())
              : null,
        ),
        _bigGap,
        const CrewText.labelLarge('Confronto'),
        _gap,
        CrewListPanel(
          children: [
            for (final source in _sources)
              _SourceRow(
                label: _label(source),
                output: data.topicPosts[source],
                unavailable: source == NanoSource.nano && !data.canUseNano
                    ? data.nanoUnavailableReason
                    : null,
                waiting: data.isWorking,
                hint: 'scrivi di cosa parlare e premi «Genera il post»',
                expanded: data.topicExpanded.contains(source),
                onTap: () => onIntent(NanoTopicPostToggled(source)),
              ),
          ],
        ),
      ],
    );
  }
}

/// Scheda «Frasi»: quali richieste capisce Platinotto.
class _SentencesTab extends StatelessWidget {
  const _SentencesTab({required this.data, required this.onIntent});

  final NanoProbeData data;
  final ValueChanged<NanoProbeIntent> onIntent;

  @override
  Widget build(BuildContext context) {
    final rows = data.rows;
    final understood = rows.where((r) => r.localUnderstood).length;
    final withNano = rows.where((r) => r.nano != null).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const CrewText.bodySmall(
          'Platinotto capisce queste richieste? L\'interprete locale lavora '
          'senza AI; Nano può aiutarlo con quelle che non capisce.',
        ),
        _gap,
        CrewText.titleMedium(
          'Il locale ne capisce $understood su ${rows.length}',
        ),
        if (withNano.isNotEmpty)
          CrewText.bodySmall(
            'Nano d\'accordo con il locale: '
            '${withNano.where((r) => r.agrees).length} su ${withNano.length}',
          ),
        _gap,
        if (data.canUseNano)
          CrewButton(
            label: 'Chiedi anche a Nano',
            style: CrewButtonStyle.secondary,
            expand: true,
            loading: data.isWorking,
            onPressed: () => onIntent(const NanoClassifyRequested()),
          )
        else
          CrewText.bodySmall('Nano: non disponibile (${data.nanoUnavailableReason}).'),
        _gap,
        CrewListPanel(
          children: [
            for (final row in rows)
              CrewListRow(
                title: row.sentence,
                subtitle: [
                  'Locale: ${row.local}',
                  if (row.nano != null || row.error != null)
                    'Nano: ${row.error ?? row.nano}'
                        '${row.elapsed == null ? '' : ' (${row.elapsed!.inMilliseconds} ms)'}',
                ].join(' · '),
                trailing: Icon(
                  row.localUnderstood
                      ? Icons.check_circle_outline
                      : Icons.help_outline_rounded,
                ),
                showChevron: false,
              ),
          ],
        ),
      ],
    );
  }
}
