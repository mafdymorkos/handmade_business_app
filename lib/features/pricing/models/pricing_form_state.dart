class PricingFormState {
  const PricingFormState({
    this.selectedProductTypeId,
    this.selectedSizeId,
    this.selectedThreadTypeId,
    this.threadCount = 1,
    this.selectedAccessoryIds = const <String>{},
    this.selectedAdditionIds = const <String>{},
    this.manualAdjustment = '',
    this.notes = '',
    this.finalCostOverride = '',
    this.isSubmitting = false,
  });

  final String? selectedProductTypeId;
  final String? selectedSizeId;
  final String? selectedThreadTypeId;
  final int threadCount;
  final Set<String> selectedAccessoryIds;
  final Set<String> selectedAdditionIds;
  final String manualAdjustment;
  final String notes;
  final String finalCostOverride;
  final bool isSubmitting;

  PricingFormState copyWith({
    String? selectedProductTypeId,
    String? selectedSizeId,
    String? selectedThreadTypeId,
    int? threadCount,
    Set<String>? selectedAccessoryIds,
    Set<String>? selectedAdditionIds,
    String? manualAdjustment,
    String? notes,
    String? finalCostOverride,
    bool? isSubmitting,
  }) {
    return PricingFormState(
      selectedProductTypeId:
          selectedProductTypeId ?? this.selectedProductTypeId,
      selectedSizeId: selectedSizeId ?? this.selectedSizeId,
      selectedThreadTypeId: selectedThreadTypeId ?? this.selectedThreadTypeId,
      threadCount: threadCount ?? this.threadCount,
      selectedAccessoryIds:
          selectedAccessoryIds ?? this.selectedAccessoryIds,
      selectedAdditionIds:
          selectedAdditionIds ?? this.selectedAdditionIds,
      manualAdjustment: manualAdjustment ?? this.manualAdjustment,
      notes: notes ?? this.notes,
      finalCostOverride: finalCostOverride ?? this.finalCostOverride,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}