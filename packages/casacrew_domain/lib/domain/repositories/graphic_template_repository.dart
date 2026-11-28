import 'package:casacrew_common/casacrew_common.dart';

import '../models/graphic_template.dart';

/// Template grafici disponibili per lo Studio.
abstract interface class GraphicTemplateRepository {
  /// Template visibili all'utente, nell'ordine in cui mostrarli.
  Future<Result<List<GraphicTemplate>>> getTemplates();
}
