import '../../../core/database/app_database.dart';

class PricingRepository {
  PricingRepository(this._database);

  final AppDatabase _database;

  Future<double?> getBaseCost({
    required String productTypeId,
    required String sizeId,
    required String threadTypeId,
  }) {
    return _database.getBaseCostForCombination(
      productTypeId: productTypeId,
      sizeId: sizeId,
      threadTypeId: threadTypeId,
    );
  }

  Future<Template?> getTemplateById(String templateId) {
    return _database.getTemplateById(templateId);
  }

  Future<void> saveTemplateFromPricing({
    required String name,
    required String productTypeId,
    required String sizeId,
    required String threadTypeId,
    required int threadCount,
    required List<String> selectedAccessoryIds,
    required List<String> selectedAdditionIds,
    required double manualAdjustment,
    required String notes,
    required double finalCost,
  }) {
    return _database.insertTemplateFromPricing(
      name: name,
      productTypeId: productTypeId,
      sizeId: sizeId,
      threadTypeId: threadTypeId,
      threadCount: threadCount,
      selectedAccessoryIds: selectedAccessoryIds,
      selectedAdditionIds: selectedAdditionIds,
      manualAdjustment: manualAdjustment,
      notes: notes,
      finalCost: finalCost,
    );
  }

  Future<void> createOrderFromPricing({
    required String description,
    required String notes,
    required String productTypeId,
    required String sizeId,
    required String threadTypeId,
    required int threadCount,
    required List<String> selectedAccessoryIds,
    required List<String> selectedAdditionIds,
    required double manualAdjustment,
    required double baseCost,
    required double finalCost,
  }) {
    return _database.insertOrderFromPricing(
      description: description,
      notes: notes,
      productTypeId: productTypeId,
      sizeId: sizeId,
      threadTypeId: threadTypeId,
      threadCount: threadCount,
      selectedAccessoryIds: selectedAccessoryIds,
      selectedAdditionIds: selectedAdditionIds,
      manualAdjustment: manualAdjustment,
      baseCost: baseCost,
      finalCost: finalCost,
    );
  }
}