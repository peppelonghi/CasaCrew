import 'dart:async';

import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_assistant/l10n/assistant_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../event/platinotto_chat_event.dart';
import '../uimodel/platinotto_chat_state.dart';
import '../viewmodel/platinotto_chat_viewmodel.dart';
import 'widgets/platinotto_chat_content.dart';

/// Chat con Platinotto sopra la home: bottom sheet sul telefono
/// (larghezza < [CrewBreakpoints.compactMax]), dialog su tablet, desktop e web.
///
/// Il ViewModel nasce con il pannello e si chiude quando il pannello si chiude
/// ([ViewModelProvider]); la conversazione resta nel manager, quindi
/// riaprendolo si ritrova tutto.
///
/// È stateful solo per ascoltare gli effetti del ViewModel (copia, conferma,
/// apertura di una bozza): il pannello non è una `BaseScreen`.
class PlatinottoChatPanel extends StatefulWidget {
  const PlatinottoChatPanel({super.key, required this.viewModel});

  final PlatinottoChatViewModel viewModel;

  /// Apre la chat: bottom sheet o dialog secondo la larghezza dello schermo.
  /// [create] fornisce il ViewModel (dalla DI, nel routing). Restituisce la
  /// bozza da aprire (Studio o Post), se l'utente l'ha chiesta.
  static Future<Draft?> show(
    BuildContext context, {
    required PlatinottoChatViewModel Function() create,
  }) {
    Widget panel() => ViewModelProvider<PlatinottoChatViewModel>.withBuilder(
      create: create,
      builder: (_, viewModel) => PlatinottoChatPanel(viewModel: viewModel),
    );

    if (MediaQuery.sizeOf(context).width >= CrewBreakpoints.compactMax) {
      return showDialog<Draft>(
        context: context,
        useRootNavigator: true,
        builder: (_) => CrewPanelDialog(child: panel()),
      );
    }
    return showModalBottomSheet<Draft>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
        ),
        child: SizedBox(
          height: MediaQuery.sizeOf(sheetContext).height * 0.85,
          child: panel(),
        ),
      ),
    );
  }

  @override
  State<PlatinottoChatPanel> createState() => _PlatinottoChatPanelState();
}

class _PlatinottoChatPanelState extends State<PlatinottoChatPanel> {
  StreamSubscription<Object?>? _effects;

  @override
  void initState() {
    super.initState();
    _effects = widget.viewModel.uiEvents.listen(_onEffect);
  }

  @override
  void dispose() {
    _effects?.cancel();
    super.dispose();
  }

  void _onEffect(Object? event) {
    if (!mounted) return;
    final l10n = AssistantLocalizations.of(context)!;
    switch (event) {
      case PlatinottoCopyEffect(:final text):
        Clipboard.setData(ClipboardData(text: text));
        ScaffoldMessenger.maybeOf(context)?.showSnackBar(
          SnackBar(content: Text(l10n.platinottoCopied)),
        );
      case PlatinottoOpenDraftEffect(:final draft):
        // Chiude il pannello: la home apre la bozza.
        Navigator.of(context).pop(draft);
      case PlatinottoConfirmReplaceCaptionEffect():
        showDialog<void>(
          context: context,
          builder: (dialogContext) => CrewDialog(
            title: l10n.platinottoReplaceCaptionTitle,
            message: l10n.platinottoReplaceCaptionMessage,
            cancelLabel: l10n.platinottoCancel,
            confirmLabel: l10n.platinottoReplace,
            destructive: true,
            onCancel: () => Navigator.of(dialogContext).pop(),
            onConfirm: () {
              Navigator.of(dialogContext).pop();
              widget.viewModel.dispatch(
                const PlatinottoUseAsCaptionConfirmed(),
              );
            },
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AssistantLocalizations.of(context)!;
    final data = widget.viewModel.state.data ?? const PlatinottoChatData();
    final conversation = data.conversation;
    // L'altezza la dà chi apre il pannello (sheet o dialog).
    return SizedBox.expand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              CasacrewSpacing.kCasacrewSpacingM,
              CasacrewSpacing.kCasacrewSpacingM,
              CasacrewSpacing.kCasacrewSpacingM,
              0,
            ),
            child: Row(
              children: [
                Expanded(child: CrewText.titleMedium(l10n.platinottoTitle)),
                // Sempre a portata: svuota la conversazione e riparte dal
                // saluto. Spento se non c'è niente da cancellare o se
                // Platinotto sta lavorando.
                CrewIconButton(
                  icon: Icons.restart_alt,
                  semanticLabel: l10n.platinottoRestart,
                  size: CrewIconButton.compactSize,
                  onPressed:
                      conversation.messages.isEmpty || conversation.isBusy
                      ? null
                      : () => widget.viewModel.dispatch(
                          const PlatinottoRestartRequested(),
                        ),
                ),
              ],
            ),
          ),
          Expanded(
            child: PlatinottoChatContent(
              data: data,
              onIntent: widget.viewModel.dispatch,
            ),
          ),
        ],
      ),
    );
  }
}
