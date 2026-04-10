// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../models/pricing_form_state.dart';
// import 'pricing_repository_provider.dart';

// final pricingControllerProvider =
//     StateNotifierProvider<PricingController, PricingFormState>((ref) {
//   return PricingController();
// });

// final selectedBaseCostProvider = FutureProvider<double?>((ref) async {
//   final ids = ref.watch(
//     pricingControllerProvider.select(
//       (state) => (
//         state.selectedProductTypeId,
//         state.selectedSizeId,
//         state.selectedThreadTypeId,
//       ),
//     ),
//   );

//   final productTypeId = ids.$1;
//   final sizeId = ids.$2;
//   final threadTypeId = ids.$3;

//   if (productTypeId == null || sizeId == null || threadTypeId == null) {
//     return null;
//   }

//   final repository = ref.read(pricingRepositoryProvider);
//   return repository.getBaseCost(
//     productTypeId: productTypeId,
//     sizeId: sizeId,
//     threadTypeId: threadTypeId,
//   );
// });

// class PricingController extends StateNotifier<PricingFormState> {
//   PricingController() : super(const PricingFormState());

//   void ensureSelections({
//     required List<String> productTypeIds,
//     required List<String> sizeIds,
//     required List<String> threadTypeIds,
//   }) {
//     final nextProductTypeId = _ensureValidId(
//       currentId: state.selectedProductTypeId,
//       availableIds: productTypeIds,
//     );
//     final nextSizeId = _ensureValidId(
//       currentId: state.selectedSizeId,
//       availableIds: sizeIds,
//     );
//     final nextThreadTypeId = _ensureValidId(
//       currentId: state.selectedThreadTypeId,
//       availableIds: threadTypeIds,
//     );

//     if (nextProductTypeId == state.selectedProductTypeId &&
//         nextSizeId == state.selectedSizeId &&
//         nextThreadTypeId == state.selectedThreadTypeId) {
//       return;
//     }

//     state = state.copyWith(
//       selectedProductTypeId: nextProductTypeId,
//       selectedSizeId: nextSizeId,
//       selectedThreadTypeId: nextThreadTypeId,
//     );
//   }

//   String? _ensureValidId({
//     required String? currentId,
//     required List<String> availableIds,
//   }) {
//     if (availableIds.isEmpty) return null;
//     if (currentId != null && availableIds.contains(currentId)) {
//       return currentId;
//     }
//     return availableIds.first;
//   }

//   void syncSelectedExtras({
//     required Set<String> validAccessoryIds,
//     required Set<String> validAdditionIds,
//   }) {
//     final filteredAccessoryIds = state.selectedAccessoryIds
//         .where(validAccessoryIds.contains)
//         .toSet();
//     final filteredAdditionIds = state.selectedAdditionIds
//         .where(validAdditionIds.contains)
//         .toSet();

//     if (filteredAccessoryIds.length == state.selectedAccessoryIds.length &&
//         filteredAdditionIds.length == state.selectedAdditionIds.length) {
//       return;
//     }

//     state = state.copyWith(
//       selectedAccessoryIds: filteredAccessoryIds,
//       selectedAdditionIds: filteredAdditionIds,
//     );
//   }

//   void selectProductType(String? id) {
//     if (id == null) return;
//     state = state.copyWith(selectedProductTypeId: id);
//   }

//   void selectSize(String? id) {
//     if (id == null) return;
//     state = state.copyWith(selectedSizeId: id);
//   }

//   void selectThreadType(String? id) {
//     if (id == null) return;
//     state = state.copyWith(selectedThreadTypeId: id);
//   }

//   void incrementThreadCount() {
//     state = state.copyWith(threadCount: state.threadCount + 1);
//   }

//   void decrementThreadCount() {
//     if (state.threadCount <= 1) return;
//     state = state.copyWith(threadCount: state.threadCount - 1);
//   }

//   void setThreadCount(int value) {
//     if (value < 1) return;
//     state = state.copyWith(threadCount: value);
//   }

//   void toggleAccessory(String id) {
//     final next = {...state.selectedAccessoryIds};
//     if (next.contains(id)) {
//       next.remove(id);
//     } else {
//       next.add(id);
//     }
//     state = state.copyWith(selectedAccessoryIds: next);
//   }

//   void toggleAddition(String id) {
//     final next = {...state.selectedAdditionIds};
//     if (next.contains(id)) {
//       next.remove(id);
//     } else {
//       next.add(id);
//     }
//     state = state.copyWith(selectedAdditionIds: next);
//   }

//   void setManualAdjustment(String value) {
//     state = state.copyWith(manualAdjustment: value);
//   }

//   void setNotes(String value) {
//     state = state.copyWith(notes: value);
//   }

//   void setFinalCostOverride(String value) {
//     state = state.copyWith(finalCostOverride: value);
//   }

//   void setSubmitting(bool value) {
//     state = state.copyWith(isSubmitting: value);
//   }

//   void resetAfterSuccess() {
//     state = state.copyWith(
//       selectedAccessoryIds: <String>{},
//       selectedAdditionIds: <String>{},
//       manualAdjustment: '',
//       notes: '',
//       finalCostOverride: '',
//       isSubmitting: false,
//       threadCount: 1,
//     );
//   }
// }

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../models/pricing_form_state.dart';
import 'pricing_repository_provider.dart';

final pricingControllerProvider =
    StateNotifierProvider<PricingController, PricingFormState>((ref) {
  return PricingController();
});

final selectedBaseCostProvider = FutureProvider<double?>((ref) async {
  final ids = ref.watch(
    pricingControllerProvider.select(
      (state) => (
        state.selectedProductTypeId,
        state.selectedSizeId,
        state.selectedThreadTypeId,
      ),
    ),
  );

  final productTypeId = ids.$1;
  final sizeId = ids.$2;
  final threadTypeId = ids.$3;

  if (productTypeId == null || sizeId == null || threadTypeId == null) {
    return null;
  }

  final repository = ref.read(pricingRepositoryProvider);
  return repository.getBaseCost(
    productTypeId: productTypeId,
    sizeId: sizeId,
    threadTypeId: threadTypeId,
  );
});

class PricingController extends StateNotifier<PricingFormState> {
  PricingController() : super(const PricingFormState());

  String? _loadedTemplateId;

  void ensureSelections({
    required List<String> productTypeIds,
    required List<String> sizeIds,
    required List<String> threadTypeIds,
  }) {
    final nextProductTypeId = _ensureValidId(
      currentId: state.selectedProductTypeId,
      availableIds: productTypeIds,
    );
    final nextSizeId = _ensureValidId(
      currentId: state.selectedSizeId,
      availableIds: sizeIds,
    );
    final nextThreadTypeId = _ensureValidId(
      currentId: state.selectedThreadTypeId,
      availableIds: threadTypeIds,
    );

    if (nextProductTypeId == state.selectedProductTypeId &&
        nextSizeId == state.selectedSizeId &&
        nextThreadTypeId == state.selectedThreadTypeId) {
      return;
    }

    state = state.copyWith(
      selectedProductTypeId: nextProductTypeId,
      selectedSizeId: nextSizeId,
      selectedThreadTypeId: nextThreadTypeId,
    );
  }

  String? _ensureValidId({
    required String? currentId,
    required List<String> availableIds,
  }) {
    if (availableIds.isEmpty) return null;
    if (currentId != null && availableIds.contains(currentId)) {
      return currentId;
    }
    return availableIds.first;
  }

  void syncSelectedExtras({
    required Set<String> validAccessoryIds,
    required Set<String> validAdditionIds,
  }) {
    final filteredAccessoryIds = state.selectedAccessoryIds
        .where(validAccessoryIds.contains)
        .toSet();
    final filteredAdditionIds = state.selectedAdditionIds
        .where(validAdditionIds.contains)
        .toSet();

    if (filteredAccessoryIds.length == state.selectedAccessoryIds.length &&
        filteredAdditionIds.length == state.selectedAdditionIds.length) {
      return;
    }

    state = state.copyWith(
      selectedAccessoryIds: filteredAccessoryIds,
      selectedAdditionIds: filteredAdditionIds,
    );
  }

  void applyTemplate({
    required String templateId,
    required Template template,
  }) {
    if (_loadedTemplateId == templateId) return;

    final accessoryIds =
        (jsonDecode(template.selectedAccessoryIdsJson) as List<dynamic>)
            .map((e) => e.toString())
            .toSet();

    final additionIds =
        (jsonDecode(template.selectedAdditionIdsJson) as List<dynamic>)
            .map((e) => e.toString())
            .toSet();

    _loadedTemplateId = templateId;

    state = PricingFormState(
      selectedProductTypeId: template.productTypeId,
      selectedSizeId: template.sizeId,
      selectedThreadTypeId: template.threadTypeId,
      threadCount: template.threadCount,
      selectedAccessoryIds: accessoryIds,
      selectedAdditionIds: additionIds,
      manualAdjustment: template.manualAdjustment == 0
          ? ''
          : template.manualAdjustment.toStringAsFixed(0),
      notes: template.notes,
      finalCostOverride: template.finalCost.toStringAsFixed(0),
      isSubmitting: false,
    );
  }

  void clearLoadedTemplate() {
    _loadedTemplateId = null;
  }

  void selectProductType(String? id) {
    if (id == null) return;
    clearLoadedTemplate();
    state = state.copyWith(selectedProductTypeId: id);
  }

  void selectSize(String? id) {
    if (id == null) return;
    clearLoadedTemplate();
    state = state.copyWith(selectedSizeId: id);
  }

  void selectThreadType(String? id) {
    if (id == null) return;
    clearLoadedTemplate();
    state = state.copyWith(selectedThreadTypeId: id);
  }

  void incrementThreadCount() {
    clearLoadedTemplate();
    state = state.copyWith(threadCount: state.threadCount + 1);
  }

  void decrementThreadCount() {
    if (state.threadCount <= 1) return;
    clearLoadedTemplate();
    state = state.copyWith(threadCount: state.threadCount - 1);
  }

  void setThreadCount(int value) {
    if (value < 1) return;
    clearLoadedTemplate();
    state = state.copyWith(threadCount: value);
  }

  void toggleAccessory(String id) {
    clearLoadedTemplate();
    final next = {...state.selectedAccessoryIds};
    if (next.contains(id)) {
      next.remove(id);
    } else {
      next.add(id);
    }
    state = state.copyWith(selectedAccessoryIds: next);
  }

  void toggleAddition(String id) {
    clearLoadedTemplate();
    final next = {...state.selectedAdditionIds};
    if (next.contains(id)) {
      next.remove(id);
    } else {
      next.add(id);
    }
    state = state.copyWith(selectedAdditionIds: next);
  }

  void setManualAdjustment(String value) {
    clearLoadedTemplate();
    state = state.copyWith(manualAdjustment: value);
  }

  void setNotes(String value) {
    clearLoadedTemplate();
    state = state.copyWith(notes: value);
  }

  void setFinalCostOverride(String value) {
    clearLoadedTemplate();
    state = state.copyWith(finalCostOverride: value);
  }

  void setSubmitting(bool value) {
    state = state.copyWith(isSubmitting: value);
  }

  void resetAfterSuccess() {
    clearLoadedTemplate();
    state = state.copyWith(
      selectedAccessoryIds: <String>{},
      selectedAdditionIds: <String>{},
      manualAdjustment: '',
      notes: '',
      finalCostOverride: '',
      isSubmitting: false,
      threadCount: 1,
    );
  }
}