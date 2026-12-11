/// Domain del modulo assistant (Platinotto, Team, AI sul dispositivo).
/// Il contratto condiviso con le altre feature resta in casacrew_domain.
library;

export 'on_device_ai/on_device_ai_repository.dart';
export 'on_device_ai/prepare_on_device_ai.dart';
export 'platinotto/chat_message.dart';
export 'platinotto/platinotto_interpreter.dart';
export 'platinotto/platinotto_manager.dart';
export 'platinotto/platinotto_property.dart';
export 'platinotto/platinotto_request.dart';
export 'platinotto/platinotto_shortcut.dart';
export 'platinotto/platinotto_state.dart';
export 'platinotto/platinotto_step.dart';
export 'platinotto/task_interpretation.dart';
export 'team/crew_task.dart';
export 'team/crew_task_runner.dart';
export 'team/generated_text.dart';
export 'team/save_caption.dart';
export 'team/task_generator.dart';
