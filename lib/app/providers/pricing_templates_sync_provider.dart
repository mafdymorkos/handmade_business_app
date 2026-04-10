import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handmade_business_app/app/services/pricing_templates_cloud_service.dart';
import 'package:handmade_business_app/app/services/pricing_templates_sync_service.dart';
import 'package:handmade_business_app/core/database/database_providers.dart';

final pricingTemplatesSyncProvider =
    Provider<PricingTemplatesSyncService>((ref) {
  return PricingTemplatesSyncService(
    ref.read(appDatabaseProvider),
    PricingTemplatesCloudService(),
  );
});