import 'package:equatable/equatable.dart';

import '../models/crew_task.dart';
import 'task_interpretation.dart';
import 'topic_post.dart';

/// La risposta del server quando l'interprete locale non ha capito.
///
/// Il server può solo indicare uno dei 9 task, chiedere un chiarimento o dare
/// una risposta breve: non inventa task e non li esegue.
sealed class RemoteInterpretation extends Equatable {
  const RemoteInterpretation();

  /// Leggibile nei log del manager.
  @override
  bool get stringify => true;
}

final class RemoteTask extends RemoteInterpretation {
  const RemoteTask(this.kind, {this.slots = TaskSlots.empty});

  final CrewTaskKind kind;
  final TaskSlots slots;

  @override
  List<Object?> get props => [kind, slots];
}

final class RemoteClarification extends RemoteInterpretation {
  const RemoteClarification(this.question);

  final String question;

  @override
  List<Object?> get props => [question];
}

final class RemoteAnswer extends RemoteInterpretation {
  const RemoteAnswer(this.text);

  final String text;

  @override
  List<Object?> get props => [text];
}

/// Il server ha scritto un post su un argomento.
final class RemoteTopicPost extends RemoteInterpretation {
  const RemoteTopicPost(this.post);

  final TopicPost post;

  @override
  List<Object?> get props => [post];
}
