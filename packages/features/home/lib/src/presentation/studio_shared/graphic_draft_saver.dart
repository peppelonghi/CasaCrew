import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';

import 'studio_graphic_exporter.dart';

/// Esito del controllo prima di esportare o salvare.
enum GraphicCheck { ok, textTooLong, signatureTooLong, fontUnavailable }

/// La logica comune a Studio Grafiche e Contenuti social per controllare,
/// esportare e salvare una grafica. Niente stato: lo tengono i viewmodel.
class GraphicDraftSaver {
  GraphicDraftSaver(this._repository, this._exporter);

  final DraftRepository _repository;
  final StudioGraphicExporter _exporter;

  /// Come la vecchia app: si misura con il font del template caricato e un
  /// testo che non sta blocca export e salvataggio.
  Future<GraphicCheck> check(GraphicSpec spec) async {
    try {
      return switch (await _exporter.checkText(spec)) {
        null => GraphicCheck.ok,
        GraphicOverflow.signature => GraphicCheck.signatureTooLong,
        GraphicOverflow.title || GraphicOverflow.body => GraphicCheck.textTooLong,
      };
    } on GraphicFontUnavailable {
      return GraphicCheck.fontUnavailable;
    }
  }

  /// Esporta e apre il salvataggio file del sistema. Falso se annullato.
  Future<bool> export(GraphicSpec spec, GraphicExportFormat format) =>
      _exporter.exportAndSave(spec, format);

  /// Qualità JPEG usata per salvare le bozze in locale e su Storage.
  static const int draftJpgQuality = 80;

  /// Disegna la grafica in JPEG compresso e salva [draft]: aggiorna se ha già
  /// un id (e se sul server non c'è più la ricrea), altrimenti la crea.
  /// Restituisce la bozza salvata, con id e immagine.
  Future<Result<Draft>> save({
    required Draft draft,
    required GraphicSpec spec,
    required String caption,
    Set<DraftChannel> channels = const {},
    SocialPublishType? placement,
  }) async {
    final bytes = await _exporter.render(
      spec,
      GraphicExportFormat.jpg,
      jpgQuality: draftJpgQuality,
    );
    final format = draftFormatOf(spec.settings.format);
    if (draft.id.isNotEmpty) {
      final updated = draft.copyWith(
        image: bytes,
        caption: caption,
        format: format,
        channels: channels,
        placement: placement,
      );
      final result = await _repository.update(updated);
      switch (result) {
        case Success():
          return Success(updated);
        case Failure(:final error) when error is! NotFoundError:
          return Failure(error);
        case Failure():
          break; // sparita dal server: si ricrea
      }
    }
    final created = await _repository.create(
      image: bytes,
      caption: caption,
      format: format,
      channels: channels,
      placement: placement,
      subject: draft.subject,
      layout: draft.layout,
      signature: draft.signature,
    );
    return switch (created) {
      Success(data: final saved) => Success(
        Draft(
          id: saved.id,
          caption: caption,
          format: format,
          channels: channels,
          placement: placement,
          image: bytes,
          subject: draft.subject,
          layout: draft.layout,
          signature: draft.signature,
          editedAt: saved.editedAt,
          syncState: saved.syncState,
          syncIssueReason: saved.syncIssueReason,
        ),
      ),
      Failure(:final error) => Failure(error),
    };
  }
}

DraftFormat draftFormatOf(GraphicFormat format) => switch (format) {
  GraphicFormat.square => DraftFormat.square,
  GraphicFormat.vertical => DraftFormat.vertical,
  GraphicFormat.story => DraftFormat.story,
};

GraphicFormat graphicFormatOf(DraftFormat format) => switch (format) {
  DraftFormat.square => GraphicFormat.square,
  DraftFormat.vertical => GraphicFormat.vertical,
  DraftFormat.story => GraphicFormat.story,
};

/// La didascalia da salvare: quella che la bozza ha già (scritta a mano, da
/// Platinotto o dal Team) vince sempre; [composed], composta dai dati
/// dell'immobile o del post, serve solo quando la bozza non ne ha una.
String keepCaption(Draft draft, String composed) =>
    draft.caption.trim().isNotEmpty ? draft.caption : composed;
