import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_assistant/l10n/assistant_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/platinotto_chat_event.dart';
import '../../uimodel/platinotto_chat_labels.dart';
import '../../uimodel/platinotto_chat_state.dart';
import '../../../shared/crew_labels.dart';
import '../../../../domain/domain.dart';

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

  @override
  Widget build(BuildContext context) {
    final l10n = AssistantLocalizations.of(context)!;
    final conversation = data.conversation;
    final step = conversation.step;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.topCenter,
            child: _ChatMessageList(
              conversation: conversation,
              step: step,
              onIntent: onIntent,
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
            child: _Composer(
              placeholder: switch (step) {
                AskClientName() => l10n.platinottoAskClient,
                AskTopic() => l10n.platinottoTopicHint,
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

class _ChatMessageList extends StatelessWidget {
  const _ChatMessageList({
    required this.conversation,
    required this.step,
    required this.onIntent,
  });

  final PlatinottoState conversation;
  final PlatinottoStep? step;
  final ValueChanged<PlatinottoChatIntent> onIntent;

  @override
  Widget build(BuildContext context) {
    final l10n = AssistantLocalizations.of(context)!;
    final footerBuilders = <WidgetBuilder>[
      if (conversation.isBusy) (_) => CrewText.bodySmall(l10n.platinottoBusy),
      if (conversation.error != null && !conversation.isBusy)
        (_) => CrewText.bodySmall(l10n.platinottoError),
      if (step != null && !conversation.isBusy)
        (_) => _StepActions(
          step: step!,
          conversation: conversation,
          onIntent: onIntent,
        ),
      if (conversation.messages.isEmpty)
        (_) => _Shortcuts(onIntent: onIntent),
    ];

    final messageCount = conversation.messages.length;
    final totalCount = footerBuilders.length + messageCount + 1;

    return ListView.builder(
      reverse: true,
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(
        CasacrewSpacing.kCasacrewSpacingM,
        CasacrewSpacing.kCasacrewSpacingL,
        CasacrewSpacing.kCasacrewSpacingM,
        CasacrewSpacing.kCasacrewSpacingM,
      ),
      itemCount: totalCount,
      itemBuilder: (context, index) {
        final Widget child;
        if (index < footerBuilders.length) {
          child = footerBuilders[index](context);
        } else {
          final msgIndex = index - footerBuilders.length;
          if (msgIndex < messageCount) {
            final message =
                conversation.messages[messageCount - 1 - msgIndex];
            child = CrewChatBubble(
              message: switch (message) {
                UserMessage(:final text) => text,
                PlatinottoMessage(:final step) => l10n.platinottoStep(step),
              },
              isUser: message is UserMessage,
            );
          } else {
            child = CrewChatBubble(
              message: l10n.platinottoGreeting,
              isUser: false,
            );
          }
        }
        return index == 0
            ? child
            : Padding(
                padding: const EdgeInsets.only(
                  bottom: CasacrewSpacing.kCasacrewSpacingS,
                ),
                child: child,
              );
      },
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
    final l10n = AssistantLocalizations.of(context)!;
    return switch (step) {
      ChooseTask(:final options) => CrewSuggestionChips(
        suggestions: [for (final kind in options) l10n.task(kind)],
        onSelected: (label) {
          final index = options.indexWhere((k) => l10n.task(k) == label);
          if (index >= 0) onIntent(PlatinottoTaskSelected(options[index]));
        },
      ),
      ChooseTopic() => CrewSuggestionChips(
        suggestions: [for (final t in DraftTopic.values) l10n.topic(t)],
        onSelected: (label) {
          final topic = DraftTopic.values
              .where((t) => l10n.topic(t) == label)
              .firstOrNull;
          if (topic != null) onIntent(PlatinottoTopicSelected(topic));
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
      TopicReady(:final topic, :final brief) => _TopicSummary(
        topic: topic,
        brief: brief,
        tone: conversation.request.tone ?? Character.empathetic,
        busy: conversation.isBusy,
        onIntent: onIntent,
      ),
      ReadyToGenerate(:final kind) => _Summary(
        kind: kind,
        request: conversation.request,
        onIntent: onIntent,
      ),
      Generated(:final kind) => _GeneratedActions(
        // La didascalia del post finisce nella bozza e si apre lo Studio.
        primary: kind == CrewTaskKind.socialPost
            ? (
                l10n.platinottoUseAndOpenStudio,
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
      CaptionSaved() => Align(
        alignment: Alignment.centerLeft,
        child: CrewButton(
          label: l10n.platinottoRestart,
          style: CrewButtonStyle.text,
          onPressed: () => onIntent(const PlatinottoRestartRequested()),
        ),
      ),
      // Dopo il saluto, «chi sei» e una richiesta non capita ricompaiono le
      // chip veloci.
      HelpAnswer(
        topic: HelpTopic.greeting || HelpTopic.about || HelpTopic.notUnderstood,
      ) =>
        _Shortcuts(onIntent: onIntent),
      HelpAnswer() ||
      NoProperty() ||
      AskClientName() ||
      AskTopic() ||
      AskTopicChange() => const SizedBox.shrink(),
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
    final l10n = AssistantLocalizations.of(context)!;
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

/// Le chip veloci: ognuna fa partire lo stesso flusso di quando lo si scrive.
class _Shortcuts extends StatelessWidget {
  const _Shortcuts({required this.onIntent});

  final ValueChanged<PlatinottoChatIntent> onIntent;

  @override
  Widget build(BuildContext context) {
    final groups = AssistantLocalizations.of(
      context,
    )!.platinottoShortcutGroups();
    return Padding(
      padding: const EdgeInsets.only(top: CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (i, (title, shortcuts)) in groups.indexed) ...[
            if (i > 0)
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewText.labelMedium(title),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewSuggestionChips(
              suggestions: [for (final (_, label) in shortcuts) label],
              onSelected: (label) {
                for (final (shortcut, l) in shortcuts) {
                  if (l == label) {
                    return onIntent(PlatinottoShortcutSelected(shortcut, label));
                  }
                }
              },
            ),
          ],
        ],
      ),
    );
  }
}

/// Riepilogo del post su un argomento: argomento, brief, tono da scegliere e
/// «Prepara il post». Niente «Chi scrive»: lo scrive sempre l'AI.
class _TopicSummary extends StatelessWidget {
  const _TopicSummary({
    required this.topic,
    required this.brief,
    required this.tone,
    required this.busy,
    required this.onIntent,
  });

  final DraftTopic topic;
  final String brief;
  final Character tone;
  final bool busy;
  final ValueChanged<PlatinottoChatIntent> onIntent;

  static const _gap = SizedBox(height: CasacrewSpacing.kCasacrewSpacingS);

  @override
  Widget build(BuildContext context) {
    final l10n = AssistantLocalizations.of(context)!;
    return CrewListPanel(
      children: [
        Padding(
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CrewText.titleMedium(l10n.topic(topic)),
              _gap,
              CrewText.bodyMedium(brief),
              _gap,
              CrewText.labelLarge(l10n.platinottoTone),
              _gap,
              CrewSegmentedControl<Character>(
                semanticLabel: l10n.platinottoTone,
                options: [
                  for (final c in Character.values)
                    CrewOptionItem(value: c, label: l10n.character(c)),
                ],
                selected: tone,
                onChanged: (c) => onIntent(PlatinottoToneChanged(c)),
              ),
              _gap,
              CrewButton(
                label: l10n.platinottoWriteTopicPost,
                size: CrewButtonSize.large,
                expand: true,
                loading: busy,
                onPressed: () =>
                    onIntent(const PlatinottoWriteTopicPostRequested()),
              ),
            ],
          ),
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
    final l10n = AssistantLocalizations.of(context)!;
    return CrewListPanel(
      children: [
        Padding(
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CrewText.titleMedium(l10n.task(kind)),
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
                      CrewOptionItem(value: c, label: l10n.character(c)),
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
