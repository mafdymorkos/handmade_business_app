// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Handmade Business';

  @override
  String get homeTitle => 'Home';

  @override
  String get pricingTitle => 'Pricing';

  @override
  String get templatesTitle => 'Templates';

  @override
  String get ordersTitle => 'Orders';

  @override
  String get materialsTitle => 'Materials';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileSectionTitle => 'Profile';

  @override
  String get preferencesSectionTitle => 'Preferences';

  @override
  String get nameLabel => 'Name';

  @override
  String get emailLabel => 'Email';

  @override
  String get themeLabel => 'Theme';

  @override
  String get languageLabel => 'Language';

  @override
  String get biometricLabel => 'Biometric';

  @override
  String get ownerName => 'Owner';

  @override
  String get ownerEmail => 'owner@example.com';

  @override
  String get biometricOff => 'Off';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'Arabic';

  @override
  String get settingsModuleLater => 'Profile module continues in Phase 8';

  @override
  String get pricingBasicSelectionTitle => 'Basic Selection';

  @override
  String get pricingBasicSelectionSubtitle =>
      'Choose the exact pricing combination. This determines the base cost.';

  @override
  String get productTypeLabel => 'Product Type';

  @override
  String get sizeLabel => 'Size';

  @override
  String get threadTypeLabel => 'Thread Type';

  @override
  String get baseCostLabel => 'Base Cost';

  @override
  String get baseCostTimesCount => 'Base Cost × Thread Count';

  @override
  String get threadCountLabel => 'Thread Count';

  @override
  String get pricingThreadCountSubtitle =>
      'Base cost is multiplied by thread count before additions.';

  @override
  String get accessoriesLabel => 'Accessories';

  @override
  String get pricingAccessoriesSubtitle =>
      'Optional paid accessories for this product.';

  @override
  String get additionsLabel => 'Handmade Additions';

  @override
  String get pricingAdditionsSubtitle =>
      'Paid handmade extras like flower or embroidery.';

  @override
  String get manualAdjustmentLabel => 'Manual Adjustment';

  @override
  String get pricingManualAdjustmentSubtitle =>
      'Use positive or negative adjustment for real-life exceptions.';

  @override
  String get manualAdjustmentHint => 'Example: 20 or -10';

  @override
  String get notesLabel => 'Notes';

  @override
  String get pricingNotesSubtitle =>
      'Notes are always important. Explain any custom detail here.';

  @override
  String get pricingNotesHint =>
      'Customer details, color notes, exceptions, delivery notes...';

  @override
  String get finalCostOverrideLabel => 'Final Cost Override';

  @override
  String get pricingFinalCostOverrideSubtitle =>
      'Leave empty to use the computed total, or enter a final custom value.';

  @override
  String get finalCostOverrideHint => 'Leave empty to use computed total';

  @override
  String get pricingSummaryTitle => 'Pricing Summary';

  @override
  String get pricingSummarySubtitle =>
      'Live breakdown before saving template or creating order.';

  @override
  String get finalCostLabel => 'Final Cost';

  @override
  String get computedTotalLabel => 'Computed Total';

  @override
  String get chooseCombinationMessage =>
      'Choose a full combination to fetch base cost.';

  @override
  String get baseCostLoadError => 'Could not load base cost.';

  @override
  String get noAccessoriesAvailable => 'No matching accessories available.';

  @override
  String get noAdditionsAvailable =>
      'No matching handmade additions available.';

  @override
  String get noBasePriceFound =>
      'No base price found for this combination. Add it first from Pricing Setup.';

  @override
  String get completePricingFieldsMessage =>
      'Complete pricing fields, add notes, and ensure base price exists first.';

  @override
  String get templateSavedSuccess => 'Template saved successfully';

  @override
  String get templateSaveError => 'Could not save template.';

  @override
  String get orderCreatedSuccess => 'Order created successfully';

  @override
  String get orderCreateError => 'Could not create order.';

  @override
  String get saveTemplateButton => 'Save Template';

  @override
  String get createOrderButton => 'Create Order';

  @override
  String get savingButton => 'Saving...';

  @override
  String get saveTemplateDialogTitle => 'Save Template';

  @override
  String get templateNameLabel => 'Template Name';

  @override
  String get templateNameHint => 'Example: Medium Bag - Cotton';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get saveButton => 'Save';

  @override
  String get searchOrdersLabel => 'Search Orders';

  @override
  String get searchOrdersHint =>
      'Search by description, notes, product, size, actor...';

  @override
  String get filtersTitle => 'Filters';

  @override
  String get filterAll => 'All';

  @override
  String get clearFiltersButton => 'Clear';

  @override
  String get applyFiltersButton => 'Apply';

  @override
  String get activeFiltersTitle => 'Active Filters';

  @override
  String get sourceLabel => 'Source';

  @override
  String get sourceManual => 'Manual';

  @override
  String get sourcePricing => 'Pricing';

  @override
  String get sourceTemplate => 'Template';

  @override
  String get paymentLabel => 'Payment';

  @override
  String get notPaidLabel => 'Not Paid';

  @override
  String get depositLabel => 'Deposit';

  @override
  String get paidLabel => 'Paid';

  @override
  String get orderStatusLabel => 'Order Status';

  @override
  String get orderStatusNew => 'New';

  @override
  String get orderStatusInProgress => 'In Progress';

  @override
  String get orderStatusDone => 'Done';

  @override
  String get orderStatusShipped => 'Shipped';

  @override
  String get orderStatusCancelled => 'Cancelled';

  @override
  String get noOrdersFound => 'No orders found.';

  @override
  String get noNotesLabel => 'No notes';

  @override
  String get createManualOrderTitle => 'Create Manual Order';

  @override
  String get createManualOrderShort => 'Manual Order';

  @override
  String get orderDescriptionLabel => 'Description';

  @override
  String get orderDescriptionHint =>
      'Example: Custom curtain with undecided color';

  @override
  String get manualOrderNotesHint =>
      'Deposit details, customer requests, pending decisions...';

  @override
  String get manualOrderPriceHint => 'Optional final cost';

  @override
  String get manualOrderValidationMessage => 'Description is required.';

  @override
  String get manualOrderCreatedSuccess => 'Manual order created successfully';

  @override
  String get manualOrderCreateError => 'Could not create manual order.';

  @override
  String get createButton => 'Create';

  @override
  String get closeButton => 'Close';

  @override
  String get orderUpdatedSuccess => 'Order updated successfully';

  @override
  String get orderUpdateError => 'Could not update order.';

  @override
  String get fromDateLabel => 'From Date';

  @override
  String get toDateLabel => 'To Date';

  @override
  String get minPriceLabel => 'Min Price';

  @override
  String get maxPriceLabel => 'Max Price';

  @override
  String get priceHint => 'Enter price';

  @override
  String get createdAtLabel => 'Created';

  @override
  String get updatedAtLabel => 'Updated';

  @override
  String get createdByLabel => 'Created By';

  @override
  String get updatedByLabel => 'Updated By';

  @override
  String get byLabel => 'By';

  @override
  String get editOrderTitle => 'Edit Order';

  @override
  String get orderStructuredDetailsTitle => 'Structured Details';

  @override
  String get orderMetadataTitle => 'Order Metadata';

  @override
  String get deleteOrderTitle => 'Delete Order';

  @override
  String get deleteOrderMessage =>
      'Are you sure you want to delete this order?';

  @override
  String get deleteButton => 'Delete';

  @override
  String get orderDeletedSuccess => 'Order deleted successfully';

  @override
  String get orderDeleteError => 'Could not delete order.';

  @override
  String get searchMaterialsLabel => 'Search Materials';

  @override
  String get searchMaterialsHint => 'Search by name, type, color, unit...';

  @override
  String get lowStockLabel => 'Low Stock';

  @override
  String get outOfStockLabel => 'Out of Stock';

  @override
  String get noMaterialsFound => 'No materials found.';

  @override
  String get addMaterialButton => 'Add Material';

  @override
  String get editMaterialTitle => 'Edit Material';

  @override
  String get materialNameLabel => 'Material Name';

  @override
  String get materialNameHint => 'Example: Cotton Thread';

  @override
  String get materialTypeLabel => 'Material Type';

  @override
  String get materialTypeHint => 'Example: Thread / Yarn / Beads';

  @override
  String get colorLabel => 'Color';

  @override
  String get colorHint => 'Example: White';

  @override
  String get unitLabel => 'Unit';

  @override
  String get unitHint => 'Example: spool / ball / piece';

  @override
  String get currentStockLabel => 'Current Stock';

  @override
  String get minStockLabel => 'Minimum Stock';

  @override
  String get shortageAmountLabel => 'Shortage Amount';

  @override
  String get addStockTitle => 'Add Stock';

  @override
  String get removeStockTitle => 'Remove Stock';

  @override
  String get setStockTitle => 'Set Exact Stock';

  @override
  String get quantityLabel => 'Quantity';

  @override
  String get invalidQuantityMessage => 'Enter a valid quantity.';

  @override
  String get materialValidationMessage =>
      'Complete all required material fields correctly.';

  @override
  String get materialSaveError => 'Could not save material.';

  @override
  String get deleteMaterialTitle => 'Delete Material';

  @override
  String get deleteMaterialMessage =>
      'Are you sure you want to delete this material?';

  @override
  String get materialDeleteError => 'Could not delete material.';

  @override
  String get setStockShort => 'Set';

  @override
  String get profileNameHint => 'Enter owner name';

  @override
  String get profileEmailHint => 'Enter owner email';

  @override
  String get saveProfileButton => 'Save Profile';

  @override
  String get profileValidationMessage => 'Enter a valid name and email.';

  @override
  String get profileSavedSuccess => 'Profile saved successfully';

  @override
  String get biometricSectionTitle => 'Biometric Security';

  @override
  String get biometricSupportedLabel => 'Device Support';

  @override
  String get biometricEnrolledLabel => 'Enrolled Biometrics';

  @override
  String get biometricTypesLabel => 'Available Types';

  @override
  String get supportedLabel => 'Supported';

  @override
  String get notSupportedLabel => 'Not Supported';

  @override
  String get enrolledLabel => 'Enrolled';

  @override
  String get notEnrolledLabel => 'Not Enrolled';

  @override
  String get noneLabel => 'None';

  @override
  String get enableBiometricLabel => 'Enable Biometric';

  @override
  String get enableBiometricSubtitle =>
      'Use device authentication for secure access checks.';

  @override
  String get biometricEnableReason => 'Confirm biometric security for this app';

  @override
  String get biometricEnabledSuccess => 'Biometric has been enabled';

  @override
  String get biometricDisabledSuccess => 'Biometric has been disabled';

  @override
  String get biometricEnableFailed =>
      'Could not enable biometric on this device';

  @override
  String get refreshBiometricButton => 'Refresh Status';

  @override
  String get testBiometricButton => 'Test Biometric';

  @override
  String get biometricTestReason => 'Authenticate to test biometric access';

  @override
  String get biometricTestSuccess => 'Biometric test succeeded';

  @override
  String get biometricTestFailed => 'Biometric test failed';

  @override
  String get appDataSectionTitle => 'App Data';

  @override
  String get appDataSectionSubtitle =>
      'Reset local settings only. Orders, materials, templates, and pricing data stay untouched.';

  @override
  String get resetSettingsButton => 'Reset Settings';

  @override
  String get resetSettingsTitle => 'Reset Settings';

  @override
  String get resetSettingsMessage =>
      'This resets profile, theme, language, and biometric preference to defaults. Continue?';

  @override
  String get resetButton => 'Reset';

  @override
  String get resetSettingsSuccess => 'Settings reset successfully';

  @override
  String get syncNowButton => 'Sync Now';

  @override
  String get syncingButton => 'Syncing...';

  @override
  String get materialsSyncSuccess => 'Materials synced successfully';

  @override
  String get materialsSyncError => 'Could not sync materials';

  @override
  String get globalSyncSuccess => 'All data synced successfully';

  @override
  String get globalSyncError => 'Could not sync all data';
}
