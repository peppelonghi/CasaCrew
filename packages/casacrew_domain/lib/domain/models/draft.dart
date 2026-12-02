import 'dart:typed_data';

import 'package:casacrew_common/casacrew_common.dart';
import 'package:equatable/equatable.dart';

import 'social_publish_type.dart';

part 'draft_subject.dart';
part 'draft_layout.dart';
part 'draft_signature.dart';
part 'draft_issue.dart';

/// Dove si vorrà pubblicare la bozza.
enum DraftChannel { instagram, facebook }

/// Formato della grafica della bozza.
enum DraftFormat { square, vertical, story }

/// Da cosa parte la bozza nello Studio. Si ricava da [Draft.subject].
enum DraftKind { property, topic }

/// A che punto è la bozza rispetto al server.
enum DraftSyncState {
  /// Uguale a quella sul server.
  synced,

  /// Modificata sul dispositivo, parte appena c'è rete.
  pending,

  /// Cambiata anche altrove sullo stesso campo: va scelta una versione.
  conflict,

  /// Il server non l'ha accettata (es. abbonamento non attivo): va corretta.
  rejected,
}

/// Bozza social: il soggetto (immobile o argomento) più la parte comune
/// (grafica, impaginazione, firma, didascalia e canali).
class Draft extends Equatable {
  const Draft({
    required this.id,
    required this.caption,
    required this.format,
    required this.subject,
    this.layout = const DraftLayout(),
    this.signature = const DraftSignature(),
    this.channels = const {},
    this.placement,
    this.image,
    this.editedAt,
    this.syncState = DraftSyncState.pending,
    this.syncIssueReason,
  });

  final String id;

  /// Didascalia, 1–2200 caratteri.
  final String caption;
  final DraftFormat format;

  /// Immobile o argomento: decide la prima parte dello Studio.
  final DraftSubject subject;

  /// Template e inquadratura.
  final DraftLayout layout;

  /// Firma dell'agente.
  final DraftSignature signature;

  final Set<DraftChannel> channels;
  final SocialPublishType? placement;

  /// La grafica salvata sul dispositivo. `null` per una bozza arrivata da un
  /// altro dispositivo: l'immagine è sul server.
  final Uint8List? image;

  /// Ultima modifica (ordine dell'elenco).
  final DateTime? editedAt;
  final DraftSyncState syncState;

  /// Per [DraftSyncState.rejected]: la regola del server violata.
  final String? syncIssueReason;

  DraftKind get kind => switch (subject) {
        PropertySubject() => DraftKind.property,
        TopicSubject() => DraftKind.topic,
      };

  /// Titolo sulla grafica, per entrambi i soggetti.
  String get title => switch (subject) {
        PropertySubject(:final title) => title,
        TopicSubject(:final title) => title,
      };

  /// La foto del soggetto (ogni ramo ha la sua).
  String? get coverImageUrl => switch (subject) {
        PropertySubject(:final coverImageUrl) => coverImageUrl,
        TopicSubject(:final coverImageUrl) => coverImageUrl,
      };

  /// Cosa manca o non va per scaricare o salvare. Vuota se la bozza è a posto.
  List<DraftIssue> get issues => subject.validate();

  bool get isValid => issues.isEmpty;

  /// La stessa bozza con un soggetto dell'altro tipo. Il nuovo soggetto parte
  /// con titolo e foto del precedente; restano impaginazione, firma,
  /// didascalia e canali. Gli altri dati del soggetto precedente si perdono.
  /// Con lo stesso tipo non cambia nulla.
  Draft switchTo(DraftKind kind) {
    if (kind == this.kind) return this;
    return copyWith(
      subject: switch (kind) {
        DraftKind.property =>
          PropertySubject(title: title, coverImageUrl: coverImageUrl),
        DraftKind.topic =>
          TopicSubject(title: title, coverImageUrl: coverImageUrl),
      },
    );
  }

  Draft copyWith({
    String? caption,
    DraftFormat? format,
    DraftSubject? subject,
    DraftLayout? layout,
    DraftSignature? signature,
    Set<DraftChannel>? channels,
    SocialPublishType? placement,
    Uint8List? image,
  }) =>
      Draft(
        id: id,
        caption: caption ?? this.caption,
        format: format ?? this.format,
        subject: subject ?? this.subject,
        layout: layout ?? this.layout,
        signature: signature ?? this.signature,
        channels: channels ?? this.channels,
        placement: placement ?? this.placement,
        image: image ?? this.image,
        editedAt: editedAt,
        syncState: syncState,
        syncIssueReason: syncIssueReason,
      );

  @override
  List<Object?> get props => [
        id,
        caption,
        format,
        subject,
        layout,
        signature,
        channels,
        placement,
        image,
        editedAt,
        syncState,
        syncIssueReason,
      ];
}
