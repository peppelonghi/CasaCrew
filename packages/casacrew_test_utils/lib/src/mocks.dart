import 'package:mocktail/mocktail.dart';
import 'package:casacrew_core/casacrew_core.dart';

/// Mock dei servizi di core usati dai ViewModel. I mock dei repository e dei
/// coordinator di una feature si dichiarano nel suo test:
/// `class MockFooRepository extends Mock implements FooRepository {}`.
class MockConnectivityService extends Mock implements ConnectivityService {}
