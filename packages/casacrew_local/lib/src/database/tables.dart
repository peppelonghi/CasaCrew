import 'package:drift/drift.dart';

/// Replace this example with tables for your app domain.
class ExampleItems extends Table {
  TextColumn get id => text()();
  TextColumn get label => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
