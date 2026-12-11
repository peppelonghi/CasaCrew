import 'package:injectable/injectable.dart';
import 'package:casacrew_debug/casacrew_debug.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_assistant/casacrew_assistant.dart';

@LazySingleton(as: DebugCoordinator)
class AppDebugCoordinator implements DebugCoordinator {
  AppDebugCoordinator();

  @override
  GraphNode getNanoProbeDestination() => AssistantRoutingModule.nanoProbeNode;
  // MASON: app-coordinator-destinations (debug)
}
