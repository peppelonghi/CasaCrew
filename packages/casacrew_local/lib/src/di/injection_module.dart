import 'package:injectable/injectable.dart';

import '../database/app_database.dart';
import '../datasource/example_item_dao.dart';

@module
abstract class LocalInjectionModule {
  @singleton
  AppDatabase get database => AppDatabase();

  @lazySingleton
  ExampleItemDao exampleItemDao(AppDatabase database) => database.exampleItemDao;
}
