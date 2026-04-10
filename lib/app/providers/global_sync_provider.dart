import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handmade_business_app/app/services/pricing_templates_cloud_service.dart';

import '../services/global_sync_service.dart';
import '../../features/materials/providers/materials_sync_providers.dart';
import '../../features/orders/providers/orders_sync_providers.dart';
import '../../app/services/pricing_templates_sync_service.dart'; // 👈 ضيف ده
import '../../core/database/database_providers.dart'; // 👈 وده

final globalSyncServiceProvider = Provider<GlobalSyncService>((ref) {
  return GlobalSyncService(
    ref.read(materialsSyncServiceProvider),
    ref.read(ordersSyncServiceProvider),
    PricingTemplatesSyncService( // 👈 ده الجديد
      ref.read(appDatabaseProvider),
      PricingTemplatesCloudService(),
    ),
  );
});