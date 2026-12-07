import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../../tab_team/screen/widgets/team_labels.dart';
import '../../event/platinotto_chat_event.dart';
import '../../uimodel/platinotto_chat_labels.dart';
import '../../uimodel/platinotto_chat_state.dart';

/// La conversazione, le azioni dell'ultimo messaggio di Platinotto (scelte,
/// riepilogo e «Prepara il testo») e il campo per scrivere.
class PlatinottoChatContent extends StatelessWidget {
  const PlatinottoChatContent({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final PlatinottoChatData data;
  final ValueChanged<PlatinottoChatIntent> onIntent;

  static const _gap = SizedBox(height: CasacrewSpacing.kCasacrewSpacingS);

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final conversation = data.conversation;
    final step = conversation.step;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            reverse: true,
            padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
            // reverse: l'ultimo messaggio resta in basso, vicino al campo.
            children: [
              if (conversation.isBusy) ...[
                CrewText.bodySmall(l10n.platinottoBusy),
                _gap,
              ],
              // Il messaggio tecnico dell'errore non arriva mai all'utente.
              if (conversation.error != null && !conversation.isBusy) ...[
                CrewText.bodySmall(l10n.platinottoError),
                _gap,
              ],
              if (step != null && !conversation.isBusy)
                _StepActions(
                  step: step,
                  conversation: conversation,
                  onIntent: onIntent,
                ),
              for (final message in conversation.messages.reversed) ...[
                _gap,
                CrewChatBubble(
                  message: switch (message) {
                    UserMessage(:final text) => text,
                    PlatinottoMessage(:final step) => l10n.platinottoStep(step),
                  },
                  isUser: message is UserMessage,
                ),
              ],
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
            child: _Composer(
              placeholder: switch (step) {
                AskClientName() => l10n.platinottoAskClient,
                AskTopicChange() => l10n.platinottoTopicChangeHint,
                _ => l10n.platinottoInputHint,
              },
              enabled: !conversation.isBusy,
              onSend: (text) => onIntent(PlatinottoSendRequested(text)),
            ),
          ),
        ),
      ],
    );
  }
}

/// Cosa si può toccare sotto l'ultimo messaggio di Platinotto.
class _StepActions extends StatelessWidget {
  const _StepActions({
    required this.step,
    required this.conversation,
    required this.onIntent,
  });

  final PlatinottoStep step;
  final PlatinottoState conversation;
  final ValueChanged<PlatinottoChatIntent> onIntent;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return switch (step) {
      ChooseTask(:final options) => CrewSuggestionChips(
        suggestions: [for (final kind in options) l10n.teamTask(kind)],
        onSelected: (label) {
          final index = options.indexWhere((k) => l10n.teamTask(k) == label);
          if (index >= 0) onIntent(PlatinottoTaskSelected(options[index]));
        },
      ),
      ChooseProperty(:final options) => CrewListPanel(
        children: [
          for (final property in options)
            CrewListRow(
              title: property.property.title,
              subtitle: property.property.city,
              onTap: () => onIntent(PlatinottoPropertySelected(property)),
            ),
        ],
      ),
      ReadyToGenerate(:final kind) => _Summary(
        kind: kind,
        request: conversation.request,
        onIntent: onIntent,
      ),
      Generated(:final kind) => _GeneratedActions(
        // Solo il post social diventa la didascalia della bozza.
        primary: kind == CrewTaskKind.socialPost
            ? (
                l10n.platinottoUseAsCaption,
                const PlatinottoUseAsCaptionRequested(),
              )
            : null,
        onIntent: onIntent,
      ),
      TopicPostReady() => _GeneratedActions(
        primary: (
          l10n.platinottoOpenGraphic,
          const PlatinottoOpenTopicPostRequested(),
        ),
        onIntent: onIntent,
      ),
      GraphicReady() => CrewButton(
        label: l10n.platinottoOpenStudio,
        icon: Icons.photo_outlined,
        size: CrewButtonSize.large,
        expand: true,
        onPressed: () => onIntent(const PlatinottoOpenGraphicRequested()),
      ),
      CaptionSaved() => Align(
        alignment: Alignment.centerLeft,
        child: CrewButton(
          label: l10n.platinottoRestart,
          style: CrewButtonStyle.text,
          onPressed: () => onIntent(const PlatinottoRestartRequested()),
        ),
      ),
      NoProperty() ||
      AskClientName() ||
      AskTopicChange() ||
      AskClarification() ||
      Answer() => const SizedBox.shrink(),
    };
  }
}

/// Sotto il testo preparato: l'azione principale ([primary], se c'è), poi
/// rifarlo, copiarlo o ricominciare da capo.
class _GeneratedActions extends StatelessWidget {
  const _GeneratedActions({required this.primary, required this.onIntent});

  final (String, PlatinottoChatIntent)? primary;
  final ValueChanged<PlatinottoChatIntent> onIntent;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return Wrap(
      spacing: CasacrewSpacing.kCasacrewSpacingS,
      runSpacing: CasacrewSpacing.kCasacrewSpacingS,
      children: [
        if (primary case (final label, final intent))
          CrewButton(label: label, onPressed: () => onIntent(intent)),
        CrewButton(
          label: l10n.platinottoRegenerate,
          style: CrewButtonStyle.secondary,
          icon: Icons.refresh_rounded,
          onPressed: () => onIntent(const PlatinottoRegenerateRequested()),
        ),
        CrewButton(
          label: l10n.platinottoCopy,
          style: CrewButtonStyle.secondary,
          icon: Icons.copy_rounded,
          onPressed: () => onIntent(const PlatinottoCopyRequested()),
        ),
        CrewButton(
          label: l10n.platinottoRestart,
          style: CrewButtonStyle.text,
          onPressed: () => onIntent(const PlatinottoRestartRequested()),
        ),
      ],
    );
  }
}

/// Riepilogo dei dati raccolti, tono, fonte e «Prepara il testo».
class _Summary extends StatelessWidget {
  const _Summary({
    required this.kind,
    required this.request,
    required this.onIntent,
  });

  final CrewTaskKind kind;
  final PlatinottoRequest request;
  final ValueChanged<PlatinottoChatIntent> onIntent;

  static const _gap = SizedBox(height: CasacrewSpacing.kCasacrewSpacingS);

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return CrewListPanel(
      children: [
        Padding(
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CrewText.titleMedium(l10n.teamTask(kind)),
              _gap,
              if (request.property case final property?)
                CrewText.bodyMedium(property.property.title),
              if (request.clientName.isNotEmpty)
                CrewText.bodyMedium(l10n.platinottoClient(request.clientName)),
              _gap,
              if (request.tone case final tone?) ...[
                CrewText.labelLarge(l10n.platinottoTone),
                _gap,
                CrewSegmentedControl<Character>(
                  semanticLabel: l10n.platinottoTone,
                  options: [
                    for (final c in Character.values)
                      CrewOptionItem(value: c, label: l10n.teamCharacter(c)),
                  ],
                  selected: tone,
                  onChanged: (c) => onIntent(PlatinottoToneChanged(c)),
                ),
              ],
              _gap,
              CrewText.labelLarge(l10n.platinottoSource),
              _gap,
              CrewSegmentedControl<TextOrigin>(
                semanticLabel: l10n.platinottoSource,
                options: [
                  CrewOptionItem(
                    value: TextOrigin.template,
                    label: l10n.platinottoSourceTemplate,
                  ),
                  CrewOptionItem(
                    value: TextOrigin.ai,
                    label: l10n.platinottoSourceAi,
                  ),
                ],
                selected: request.source,
                onChanged: (s) => onIntent(PlatinottoSourceChanged(s)),
              ),
              _gap,
              CrewButton(
                label: l10n.platinottoGenerate,
                size: CrewButtonSize.large,
                expand: true,
                onPressed: () => onIntent(const PlatinottoGenerateRequested()),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Campo di scrittura. È stateful solo per il controller: il testo inviato
/// va al ViewModel e il campo si svuota.
class _Composer extends StatefulWidget {
  const _Composer({
    required this.placeholder,
    required this.enabled,
    required this.onSend,
  });

  final String placeholder;
  final bool enabled;
  final ValueChanged<String> onSend;

  @override
  State<_Composer> createState() => _ComposerState();
}

class _ComposerState extends State<_Composer> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (!widget.enabled || text.isEmpty) return;
    widget.onSend(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) => CrewChatComposer(
    controller: _controller,
    placeholder: widget.placeholder,
    onSendPressed: widget.enabled ? _send : null,
    onSubmitted: (_) => _send(),
  );
}
