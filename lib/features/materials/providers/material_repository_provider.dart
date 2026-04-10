import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handmade_business_app/features/materials/repositories/material_repository.dart';

import '../../../core/database/database_providers.dart';

final materialsRepositoryProvider = Provider<MaterialsRepository>((ref) {
  final database = ref.read(appDatabaseProvider);
  return MaterialsRepository(database);
});