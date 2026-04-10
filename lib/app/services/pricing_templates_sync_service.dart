import '../../core/database/app_database.dart';
import 'pricing_templates_cloud_service.dart';

class PricingTemplatesSyncService {
  PricingTemplatesSyncService(this.db, this.cloud);

  final AppDatabase db;
  final PricingTemplatesCloudService cloud;

  Future<void> syncNow() async {
    await _push();

    try {
      await _pull();
    } catch (_) {}

    try {
      await _push();
    } catch (_) {}
  }

  // ================= PUSH =================
  Future<void> _push() async {
    final types = await db.getAllProductTypes();
    for (final t in types) {
      await cloud.upsertSetup(
        id: t.id,
        data: {
          'id': t.id,
          'type': 'product_type',
          'name': t.name,
          'updatedAt': t.updatedAt.millisecondsSinceEpoch,
        },
      );
    }

    final sizes = await db.getAllSizes();
    for (final s in sizes) {
      await cloud.upsertSetup(
        id: s.id,
        data: {
          'id': s.id,
          'type': 'size',
          'name': s.name,
          'updatedAt': s.updatedAt.millisecondsSinceEpoch,
        },
      );
    }

    final threads = await db.getAllThreadTypes();
    for (final t in threads) {
      await cloud.upsertSetup(
        id: t.id,
        data: {
          'id': t.id,
          'type': 'thread',
          'name': t.name,
          'updatedAt': t.updatedAt.millisecondsSinceEpoch,
        },
      );
    }

    final templates = await db.watchAllTemplates().first;
    for (final t in templates) {
      await cloud.upsertTemplate(
        id: t.id,
        data: {
          'id': t.id,
          'name': t.name,
          'productTypeId': t.productTypeId,
          'sizeId': t.sizeId,
          'threadTypeId': t.threadTypeId,
          'threadCount': t.threadCount,
          'selectedAccessoryIdsJson': t.selectedAccessoryIdsJson,
          'selectedAdditionIdsJson': t.selectedAdditionIdsJson,
          'manualAdjustment': t.manualAdjustment,
          'notes': t.notes,
          'finalCost': t.finalCost,
          'updatedAt': t.updatedAt.millisecondsSinceEpoch,
        },
      );
    }
  }

  // ================= PULL =================
  Future<void> _pull() async {
    final setup = await cloud.fetchAllSetup();

    final existingTypes = await db.getAllProductTypes();
    final existingSizes = await db.getAllSizes();
    final existingThreads = await db.getAllThreadTypes();

    for (final item in setup) {
      final type = item['type']?.toString();
      final name = item['name']?.toString();

      if (name == null || name.trim().isEmpty) continue;

      if (type == 'product_type') {
        final exists = existingTypes.any((e) => e.name == name);
        if (!exists) {
          await db.addProductType(name);
        }
      }

      if (type == 'size') {
        final exists = existingSizes.any((e) => e.name == name);
        if (!exists) {
          await db.addSize(name);
        }
      }

      if (type == 'thread') {
        final exists = existingThreads.any((e) => e.name == name);
        if (!exists) {
          await db.addThreadType(name);
        }
      }
    }

    final templates = await cloud.fetchAllTemplates();
    final existingTemplates = await db.watchAllTemplates().first;

    for (final t in templates) {
      final name = t['name']?.toString();
      final productTypeId = t['productTypeId']?.toString();
      final sizeId = t['sizeId']?.toString();
      final threadTypeId = t['threadTypeId']?.toString();
      final threadCount = int.tryParse(t['threadCount']?.toString() ?? '');

      if (name == null ||
          productTypeId == null ||
          sizeId == null ||
          threadTypeId == null ||
          threadCount == null) {
        continue;
      }

      final exists = existingTemplates.any((e) => e.name == name);
      if (exists) continue;

      await db.insertTemplateFromPricing(
        name: name,
        productTypeId: productTypeId,
        sizeId: sizeId,
        threadTypeId: threadTypeId,
        threadCount: threadCount,
        selectedAccessoryIds: const [],
        selectedAdditionIds: const [],
        manualAdjustment: _toDouble(t['manualAdjustment']),
        notes: t['notes']?.toString() ?? '',
        finalCost: _toDouble(t['finalCost']),
      );
    }
  }

  double _toDouble(dynamic v) {
    if (v == null) return 0;
    if (v is num) return v.toDouble();
    return double.tryParse(v.toString()) ?? 0;
  }
}
