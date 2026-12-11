import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';

import '../../studio_shared/graphic_draft_saver.dart';

enum PostSection { template, signature }

/// Dati di prova di Contenuti social: gli stessi testi della vecchia app
/// (`editorialDefault`).
const TopicSubject demoTopicSubject = TopicSubject(
  topic: DraftTopic.curiosita,
  title: 'Una casa racconta chi la abita.',
  body:
      'Condividi un consiglio utile con chi sta pensando al suo prossimo passo.',
  coverImageUrl: demoPropertyPhoto,
);

const Draft _defaultPostDraft = Draft(
  id: '',
  caption: '',
  format: DraftFormat.vertical,
  subject: demoTopicSubject,
  layout: DraftLayout(templateId: '', cropX: 50, cropY: 50),
  signature: DraftSignature(),
);

/// Stato del tab Contenuti social: un post su un argomento.
class PostData {
  final Draft draft;
  final PostSection selectedSection;
  final List<GraphicTemplate> templates;
  final bool templatesFailed;
  final bool isExporting;
  final bool isSavingDraft;

  /// «Crea con l'AI» in corso.
  final bool isWritingWithAi;
  final bool hasSavedSignature;
  final bool hasProfilePortrait;
  final bool hasProfileLogo;

  const PostData({
    this.draft = _defaultPostDraft,
    this.selectedSection = PostSection.template,
    this.templates = const [],
    this.templatesFailed = false,
    this.isExporting = false,
    this.isSavingDraft = false,
    this.isWritingWithAi = false,
    this.hasSavedSignature = false,
    this.hasProfilePortrait = false,
    this.hasProfileLogo = false,
  });

  TopicSubject get subject => switch (draft.subject) {
    final TopicSubject t => t,
    PropertySubject() => const TopicSubject(),
  };

  DraftTopic get topic => subject.topic;
  String get title => subject.title;
  String get body => subject.body ?? '';
  String? get coverImageUrl => subject.coverImageUrl;
  DraftSignature get signature => draft.signature;
  String get templateId => draft.layout.templateId ?? '';
  GraphicFormat get graphicFormat => graphicFormatOf(draft.format);
  double get cropX => draft.layout.cropX ?? 50;
  double get cropY => draft.layout.cropY ?? 50;

  List<DraftIssue> get issues => draft.issues;
  bool get canDownload => draft.isValid;
  bool get isEditingExistingDraft => draft.id.isNotEmpty;

  /// I dati sono ancora quelli dimostrativi intatti (nessun campo modificato).
  bool get isDemoData =>
      !isEditingExistingDraft && draft.subject == demoTopicSubject;

  PostData copyWith({
    Draft? draft,
    bool resetDraftId = false,
    PostSection? selectedSection,
    DraftTopic? topic,
    String? title,
    String? body,
    String? coverImageUrl,
    bool clearCoverImage = false,
    String? templateId,
    GraphicFormat? graphicFormat,
    double? cropX,
    double? cropY,
    DraftSignature? signature,
    List<GraphicTemplate>? templates,
    bool? templatesFailed,
    bool? isExporting,
    bool? isSavingDraft,
    bool? isWritingWithAi,
    bool? hasSavedSignature,
    bool? hasProfilePortrait,
    bool? hasProfileLogo,
  }) {
    final base = draft ?? this.draft;
    final current = switch (base.subject) {
      final TopicSubject t => t,
      PropertySubject() => const TopicSubject(),
    };
    final layout = base.layout;
    return PostData(
      draft: _withId(base, resetDraftId ? '' : base.id).copyWith(
        format: graphicFormat != null ? draftFormatOf(graphicFormat) : null,
        subject: TopicSubject(
          topic: topic ?? current.topic,
          title: title ?? current.title,
          body: body ?? current.body,
          coverImageUrl: clearCoverImage
              ? null
              : (coverImageUrl ?? current.coverImageUrl),
        ),
        layout: DraftLayout(
          templateId: templateId ?? layout.templateId,
          cropX: cropX ?? layout.cropX,
          cropY: cropY ?? layout.cropY,
        ),
        signature: signature,
      ),
      selectedSection: selectedSection ?? this.selectedSection,
      templates: templates ?? this.templates,
      templatesFailed: templatesFailed ?? this.templatesFailed,
      isExporting: isExporting ?? this.isExporting,
      isSavingDraft: isSavingDraft ?? this.isSavingDraft,
      isWritingWithAi: isWritingWithAi ?? this.isWritingWithAi,
      hasSavedSignature: hasSavedSignature ?? this.hasSavedSignature,
      hasProfilePortrait: hasProfilePortrait ?? this.hasProfilePortrait,
      hasProfileLogo: hasProfileLogo ?? this.hasProfileLogo,
    );
  }

  /// Dati di prova: testi e foto demo, inquadratura al centro, nuovo post.
  PostData copyWithDemoData() => copyWith(
    draft: draft.copyWith(subject: demoTopicSubject),
    resetDraftId: true,
    cropX: 50,
    cropY: 50,
    selectedSection: PostSection.template,
  );

  factory PostData.fromDraft(
    Draft draft, {
    List<GraphicTemplate> templates = const [],
    bool templatesFailed = false,
    bool hasSavedSignature = false,
    bool hasProfilePortrait = false,
    bool hasProfileLogo = false,
  }) {
    final templateId = draft.layout.templateId ?? '';
    return PostData(
      draft: draft.copyWith(
        layout: draft.layout.copyWith(
          templateId: templateId.isNotEmpty
              ? templateId
              : (templates.isNotEmpty ? templates.first.id : ''),
        ),
      ),
      templates: templates,
      templatesFailed: templatesFailed,
      hasSavedSignature: hasSavedSignature,
      hasProfilePortrait: hasProfilePortrait,
      hasProfileLogo: hasProfileLogo,
    );
  }
}

Draft _withId(Draft d, String id) => id == d.id
    ? d
    : Draft(
        id: id,
        caption: d.caption,
        format: d.format,
        subject: d.subject,
        layout: d.layout,
        signature: d.signature,
        channels: d.channels,
        placement: d.placement,
        image: d.image,
        editedAt: d.editedAt,
        syncState: d.syncState,
        syncIssueReason: d.syncIssueReason,
      );
