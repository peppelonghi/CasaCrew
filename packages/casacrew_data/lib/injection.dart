import 'package:injectable/injectable.dart';

/// Build-time marker for this package's Injectable registrations.
@InjectableInit.microPackage()
void generateDataModule() {}
