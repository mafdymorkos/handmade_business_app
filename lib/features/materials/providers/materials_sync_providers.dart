import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/services/materials_cloud_service.dart';
import '../../../core/database/database_providers.dart';
import '../services/materials_sync_service.dart';

final materialsCloudServiceProvider = Provider<MaterialsCloudService>((ref) {
  return MaterialsCloudService();
});

final materialsSyncServiceProvider = Provider<MaterialsSyncService>((ref) {
  final database = ref.read(appDatabaseProvider);
  final cloud = ref.read(materialsCloudServiceProvider);
  return MaterialsSyncService(database, cloud);
});

final materialsSyncingProvider = StateProvider<bool>((ref) => false);