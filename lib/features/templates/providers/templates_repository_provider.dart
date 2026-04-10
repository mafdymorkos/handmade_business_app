import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_providers.dart';
import '../repositories/templates_repository.dart';

final templatesRepositoryProvider = Provider<TemplatesRepository>((ref) {
  final database = ref.read(appDatabaseProvider);
  return TemplatesRepository(database);
});