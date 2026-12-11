import 'package:flutter/material.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import '../event/debug_event.dart';
import '../uimodel/debug_state.dart';
import '../viewmodel/debug_viewmodel.dart';

class DebugScreen
    extends BaseScreen<DebugViewModel, UiState<DebugData>, DebugIntent> {
  DebugScreen({
    super.key,
    required DebugViewModel viewModel,
  }) : super(
         viewModel: viewModel,
         compactBuilder: (_, state, vm, _) {
           final data = state.data;
           if (data == null) return const SizedBox.shrink();
           return _DebugContentPhone(data: data, onIntent: vm.dispatch);
         },
       );
}

class _DebugContentPhone extends StatefulWidget {
  const _DebugContentPhone({required this.data, required this.onIntent});

  final DebugData data;
  final ValueChanged<DebugIntent> onIntent;

  @override
  State<_DebugContentPhone> createState() => _DebugContentPhoneState();
}

class _DebugContentPhoneState extends State<_DebugContentPhone> {
  String _selectedFormat = 'verticale';
  final Set<String> _selectedFilters = {'immobili', 'editoriali'};
  int _bottomNavIndex = 0;
  int _sidebarIndex = 0;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
          children: [
            CrewHomeHeader(
              title: 'Componenti',
              subtitle: 'Casa Crew Glass · Design System',
              trailing: CrewIconButton(
                icon: Icons.palette_outlined,
                semanticLabel: 'Personalizza aspetto',
                onPressed: () {},
              ),
            ),

            CrewButton(
              label: 'Prova Gemini Nano',
              icon: Icons.memory_rounded,
              expand: true,
              onPressed: () =>
                  widget.onIntent(const DebugNanoProbeRequested()),
            ),

            const CrewSectionHeader('Superfici'),
            const CrewGlass(
              level: CrewGlassLevel.panel,
              padding: EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CrewText.titleMedium('Pannello · CrewGlass(level: panel)'),
                  SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
                  CrewText.bodySmall('blur 24 · card, barra di navigazione, sidebar'),
                ],
              ),
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            const CrewGlass(
              level: CrewGlassLevel.overlay,
              padding: EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CrewText.titleMedium('Sovrapposto · CrewGlass(level: overlay)'),
                  SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
                  CrewText.bodySmall('blur 28 · dialog, menu, sheet, toast'),
                ],
              ),
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            const CrewGlass(
              level: CrewGlassLevel.solid,
              padding: EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CrewText.titleMedium('Solido · CrewGlass(level: solid)'),
                  SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
                  CrewText.bodySmall('nessun blur · fallback ad alto contrasto'),
                ],
              ),
            ),

            const CrewSectionHeader('Testata'),
            CrewAppBar(
              title: 'Villa singola · Ragusa',
              statusChip: const CrewStatusChip(
                label: 'In bozza',
                tone: CrewStatusTone.info,
              ),
              onLeadingPressed: () {},
              actions: [
                CrewIconButton(
                  icon: Icons.folder_outlined,
                  semanticLabel: 'Cartella',
                  onPressed: () {},
                ),
                CrewIconButton(
                  icon: Icons.more_horiz_rounded,
                  semanticLabel: 'Altre azioni',
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewAppBar.flow(
              title: 'Scegli il modello',
              flowContextLabel: 'Nuova grafica',
              flowSteps: const ['Immobile', 'Modello', 'Testi', 'Esporta'],
              currentStepIndex: 1,
              onLeadingPressed: () {},
            ),

            const CrewSectionHeader('Pulsanti'),
            Wrap(
              spacing: CasacrewSpacing.kCasacrewSpacingS,
              runSpacing: CasacrewSpacing.kCasacrewSpacingS,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                CrewButton(
                  label: 'Salva',
                  size: CrewButtonSize.large,
                  onPressed: () {},
                ),
                CrewButton(
                  label: 'Annulla',
                  style: CrewButtonStyle.text,
                  onPressed: () {},
                ),
                CrewButton(
                  label: 'Aggiungi foto',
                  icon: Icons.add_rounded,
                  style: CrewButtonStyle.secondary,
                  onPressed: () {},
                ),
                const CrewButton(
                  label: 'Disabilitato',
                  enabled: false,
                  onPressed: null,
                ),
                CrewButton(
                  label: 'Salvataggio…',
                  loading: true,
                  onPressed: () {},
                ),
                CrewButton(
                  label: 'Elimina bozza',
                  icon: Icons.delete_outline_rounded,
                  style: CrewButtonStyle.secondary,
                  destructive: true,
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            Align(
              alignment: Alignment.centerLeft,
              child: CrewAssistantLauncher(
                label: 'Chiedi a Platinotto',
                onPressed: () {},
              ),
            ),

            const CrewSectionHeader('Filtri e stato'),
            CrewSegmentedControl<String>(
              options: const [
                CrewOptionItem(value: 'verticale', label: 'Verticale'),
                CrewOptionItem(value: 'storia', label: 'Storia'),
              ],
              selected: _selectedFormat,
              onChanged: (value) => setState(() => _selectedFormat = value),
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewFilterChips<String>(
              options: const [
                CrewOptionItem(value: 'immobili', label: 'Immobili'),
                CrewOptionItem(value: 'editoriali', label: 'Editoriali'),
                CrewOptionItem(value: 'social', label: 'Social'),
                CrewOptionItem(value: 'bozze', label: 'Bozze'),
              ],
              selected: _selectedFilters,
              onToggle: (value) {
                setState(() {
                  if (_selectedFilters.contains(value)) {
                    _selectedFilters.remove(value);
                  } else {
                    _selectedFilters.add(value);
                  }
                });
              },
              onReset: () => setState(() => _selectedFilters.clear()),
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            const Wrap(
              spacing: CasacrewSpacing.kCasacrewSpacingS,
              runSpacing: CasacrewSpacing.kCasacrewSpacingS,
              children: [
                CrewStatusChip(label: 'Pubblicato', tone: CrewStatusTone.success),
                CrewStatusChip(label: 'Da rivedere', tone: CrewStatusTone.warning),
                CrewStatusChip(label: 'In bozza', tone: CrewStatusTone.info),
                CrewStatusChip(label: 'Archiviato', tone: CrewStatusTone.neutral),
                CrewStatusChip(label: 'Errore', tone: CrewStatusTone.error),
                CrewRoleBadge(label: 'Owner'),
                CrewRoleBadge(label: 'Agent', tone: CrewStatusTone.neutral),
              ],
            ),

            const CrewSectionHeader('Righe e card'),
            CrewListPanel(
              children: [
                CrewListRow(
                  leading: const CrewAvatar(initials: 'MR'),
                  title: 'Marco Rossi',
                  subtitle: 'Agente immobiliare',
                  onTap: () {},
                ),
                CrewListRow(
                  leading: const CrewAvatar(icon: Icons.calendar_today_outlined),
                  title: 'Visita in C.da Bruce',
                  subtitle: 'Oggi · 16:30 – 17:00',
                  onTap: () {},
                ),
                const CrewListRow(
                  leading: CrewAvatar(icon: Icons.description_outlined),
                  title: 'Post «La luce»',
                  subtitle: 'Modificato ieri',
                  trailing: CrewStatusChip(
                    label: 'Bozza',
                    tone: CrewStatusTone.info,
                  ),
                ),
              ],
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            const CrewGlass(
              padding: EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CrewText.titleSmall('Scheda immobile'),
                  SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
                  CrewKeyValueRow(label: 'Prezzo', value: '€ 1.200.000'),
                  CrewKeyValueRow(label: 'Superficie', value: '416 m²'),
                  CrewKeyValueRow(label: 'Locali', value: '15'),
                  CrewKeyValueRow(label: 'Bagni', value: '5'),
                ],
              ),
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewMediaCard(
              badgeLabel: 'Immobile',
              title: 'Villa singola',
              subtitle: 'Ragusa · C.da Bruce · 416 m²',
              priceOrMetric: '€ 1.200.000',
              onTap: () {},
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewHighlightCard(
              kicker: 'Prossimo appuntamento',
              title: 'Acquisizione · Via Roma',
              subtitle: 'Oggi · 16:30 – 17:00',
              actionLabel: 'Apri in agenda',
              onActionPressed: () {},
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            const CrewInlineNotice(
              message: 'Testo proposto da Platinotto. Controllalo prima di pubblicare.',
              tone: CrewNoticeTone.info,
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            const CrewInlineNotice(
              message: 'Google Calendar non è collegato.',
              tone: CrewNoticeTone.warning,
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewActionCard(
              icon: Icons.photo_library_outlined,
              title: 'Studio grafico',
              subtitle: 'Crea la grafica di un immobile',
              onTap: () {},
            ),

            const CrewSectionHeader('Campi'),
            const CrewTextField(
              label: 'Titolo annuncio',
              hintText: 'Villa singola',
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            const CrewTextField(
              label: 'Email',
              hintText: 'm.rossi@esempio',
              errorText: 'Indirizzo email non valido',
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            const CrewTextField(
              label: 'Codice riferimento',
              hintText: '40001074-106',
              helperText: 'Importato, non modificabile',
              enabled: false,
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewDropdownField(
              label: 'Modello',
              valueText: 'Platinum classico',
              onTap: () {},
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            const CrewTextArea(
              label: 'Note per il post',
              hintText: 'Apri le finestre e valorizza gli spazi.',
            ),

            const CrewSectionHeader('Feedback'),
            const CrewLoading(message: 'Carico i lavori recenti…'),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewEmptyState(
              title: 'Nessuna bozza',
              message: 'Crea il primo post per trovarlo qui.',
              actionLabel: 'Nuovo post',
              onAction: () {},
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewErrorState(
              title: 'Agenda non disponibile',
              message: 'Controlla la connessione e riprova.',
              onRetry: () {},
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewToast(
              message: 'Bozza salvata',
              actionLabel: 'Apri',
              onAction: () {},
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            Align(
              alignment: Alignment.centerLeft,
              child: CrewButton(
                label: 'Apri CrewDialog',
                style: CrewButtonStyle.secondary,
                onPressed: () {
                  showDialog<void>(
                    context: context,
                    builder: (dialogContext) => CrewDialog(
                      title: 'Eliminare la bozza?',
                      message:
                          '«La luce cambia la casa» verrà rimossa. Le foto restano in galleria.',
                      confirmLabel: 'Elimina bozza',
                      destructive: true,
                      onConfirm: () => Navigator.of(dialogContext).pop(),
                    ),
                  );
                },
              ),
            ),

            const CrewSectionHeader('Platinotto'),
            const CrewChatBubble(
              message: 'Preparami un post per la villa di Ragusa.',
              isUser: true,
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            const CrewChatBubble(
              message: 'Ecco una proposta. Vuoi un tono più formale?',
              isUser: false,
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewSuggestionChips(
              suggestions: const ['Più breve', 'Più formale'],
              onSelected: (_) {},
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewChatComposer(
              onVoicePressed: () {},
              onSendPressed: () {},
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewVoiceBar(onStopPressed: () {}),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewAssistantContentCard(
              badgeLabel: 'Bozza social',
              title: 'La luce cambia la casa.',
              body: 'Apri le finestre e valorizza gli spazi.',
              primaryActionLabel: 'Apri nell’editor',
              onPrimaryAction: () {},
              onSecondaryAction: () {},
            ),

            const CrewSectionHeader('Navigazione'),
            CrewBottomNav(
              selectedIndex: _bottomNavIndex,
              onSelected: (i) => setState(() => _bottomNavIndex = i),
              onMorePressed: () {},
              items: const [
                CrewNavItem(label: 'Recenti', icon: Icons.home_outlined),
                CrewNavItem(label: 'Team', icon: Icons.group_outlined),
                CrewNavItem(label: 'Studio', icon: Icons.photo_outlined),
                CrewNavItem(label: 'Bozze', icon: Icons.description_outlined),
              ],
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewSidebar(
              selectedIndex: _sidebarIndex,
              onSelected: (i) => setState(() => _sidebarIndex = i),
              items: const [
                CrewNavItem(label: 'Recenti', icon: Icons.home_outlined),
                CrewNavItem(label: 'Team', icon: Icons.group_outlined),
                CrewNavItem(label: 'Studio', icon: Icons.photo_outlined),
                CrewNavItem(label: 'Bozze', icon: Icons.description_outlined),
              ],
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewMoreMenu(
              items: [
                CrewNavItem(
                  label: 'Agenda',
                  icon: Icons.calendar_today_outlined,
                  onTap: () {},
                ),
                CrewNavItem(
                  label: 'Materiali salvati',
                  icon: Icons.folder_outlined,
                  onTap: () {},
                ),
              ],
            ),

            const CrewSectionHeader('Tipografia'),
            const CrewGlass(
              padding: EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CrewText.displaySmall('Display Small'),
                  CrewText.headlineMedium('Headline Medium'),
                  CrewText.titleLarge('Title Large'),
                  CrewText.bodyLarge('Body Large'),
                  CrewText.bodySmall('Body Small · Dettaglio secondario'),
                  CrewText.brand('CASA CREW'),
                ],
              ),
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXXL),
          ],
        ),
      ),
    );
  }
}
