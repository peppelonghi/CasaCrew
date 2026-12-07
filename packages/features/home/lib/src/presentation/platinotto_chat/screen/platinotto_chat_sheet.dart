import 'dart:async';

import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../event/platinotto_chat_event.dart';
import '../uimodel/platinotto_chat_state.dart';
import '../viewmodel/platinotto_chat_viewmodel.dart';
import 'widgets/platinotto_chat_content.dart';

/// Chat con Platinotto in un bottom sheet sopra la home.
///
/// Il ViewModel nasce con il sheet e si chiude quando il sheet si chiude
/// ([ViewModelProvider]); la conversazione resta nel manager, quindi
/// riaprendo il sheet si ritrova tutto.
///
/// È stateful solo per ascoltare gli effetti del ViewModel (copia, conferma,
/// apertura di una bozza): il sheet non è una `BaseScreen`.
class PlatinottoChatSheet extends StatefulWidget {
  const PlatinottoChatSheet({super.key, required this.viewModel});

  final PlatinottoChatViewModel viewModel;

  /// Apre il sheet. [create] fornisce il ViewModel (dalla DI, nel routing).
  /// Restituisce la bozza da aprire (Studio o Post), se l'utente l'ha chiesta.
  static Future<Draft?> show(
    BuildContext context, {
    required PlatinottoChatViewModel Function() create,
  }) => showModalBottomSheet<Draft>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
      ),
      child: ViewModelProvider<PlatinottoChatViewModel>.withBuilder(
        create: create,
        builder: (_, viewModel) => PlatinottoChatSheet(viewModel: viewModel),
      ),
    ),
  );

  @override
  State<PlatinottoChatSheet> createState() => _PlatinottoChatSheetState();
}

class _PlatinottoChatSheetState extends State<PlatinottoChatSheet> {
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
    final l10n = HomeLocalizations.of(context)!;
    switch (event) {
      case PlatinottoCopyEffect(:final text):
        Clipboard.setData(ClipboardData(text: text));
        ScaffoldMessenger.maybeOf(context)?.showSnackBar(
          SnackBar(content: Text(l10n.platinottoCopied)),
        );
      case PlatinottoOpenDraftEffect(:final draft):
        // Chiude il sheet: la home apre la bozza.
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
    final l10n = HomeLocalizations.of(context)!;
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.85,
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
            child: CrewText.titleMedium(l10n.platinottoTitle),
          ),
          Expanded(
            child: PlatinottoChatContent(
              data: widget.viewModel.state.data ?? const PlatinottoChatData(),
              onIntent: widget.viewModel.dispatch,
            ),
          ),
        ],
      ),
    );
  }
}
