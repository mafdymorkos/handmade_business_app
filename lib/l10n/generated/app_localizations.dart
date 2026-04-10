import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Handmade Business'**
  String get appTitle;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// No description provided for @pricingTitle.
  ///
  /// In en, this message translates to:
  /// **'Pricing'**
  String get pricingTitle;

  /// No description provided for @templatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get templatesTitle;

  /// No description provided for @ordersTitle.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get ordersTitle;

  /// No description provided for @materialsTitle.
  ///
  /// In en, this message translates to:
  /// **'Materials'**
  String get materialsTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileSectionTitle;

  /// No description provided for @preferencesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferencesSectionTitle;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @themeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeLabel;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @biometricLabel.
  ///
  /// In en, this message translates to:
  /// **'Biometric'**
  String get biometricLabel;

  /// No description provided for @ownerName.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get ownerName;

  /// No description provided for @ownerEmail.
  ///
  /// In en, this message translates to:
  /// **'owner@example.com'**
  String get ownerEmail;

  /// No description provided for @biometricOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get biometricOff;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get languageArabic;

  /// No description provided for @settingsModuleLater.
  ///
  /// In en, this message translates to:
  /// **'Profile module continues in Phase 8'**
  String get settingsModuleLater;

  /// No description provided for @pricingBasicSelectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Basic Selection'**
  String get pricingBasicSelectionTitle;

  /// No description provided for @pricingBasicSelectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the exact pricing combination. This determines the base cost.'**
  String get pricingBasicSelectionSubtitle;

  /// No description provided for @productTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Product Type'**
  String get productTypeLabel;

  /// No description provided for @sizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get sizeLabel;

  /// No description provided for @threadTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Thread Type'**
  String get threadTypeLabel;

  /// No description provided for @baseCostLabel.
  ///
  /// In en, this message translates to:
  /// **'Base Cost'**
  String get baseCostLabel;

  /// No description provided for @baseCostTimesCount.
  ///
  /// In en, this message translates to:
  /// **'Base Cost × Thread Count'**
  String get baseCostTimesCount;

  /// No description provided for @threadCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Thread Count'**
  String get threadCountLabel;

  /// No description provided for @pricingThreadCountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Base cost is multiplied by thread count before additions.'**
  String get pricingThreadCountSubtitle;

  /// No description provided for @accessoriesLabel.
  ///
  /// In en, this message translates to:
  /// **'Accessories'**
  String get accessoriesLabel;

  /// No description provided for @pricingAccessoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Optional paid accessories for this product.'**
  String get pricingAccessoriesSubtitle;

  /// No description provided for @additionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Handmade Additions'**
  String get additionsLabel;

  /// No description provided for @pricingAdditionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Paid handmade extras like flower or embroidery.'**
  String get pricingAdditionsSubtitle;

  /// No description provided for @manualAdjustmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Manual Adjustment'**
  String get manualAdjustmentLabel;

  /// No description provided for @pricingManualAdjustmentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use positive or negative adjustment for real-life exceptions.'**
  String get pricingManualAdjustmentSubtitle;

  /// No description provided for @manualAdjustmentHint.
  ///
  /// In en, this message translates to:
  /// **'Example: 20 or -10'**
  String get manualAdjustmentHint;

  /// No description provided for @notesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesLabel;

  /// No description provided for @pricingNotesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Notes are always important. Explain any custom detail here.'**
  String get pricingNotesSubtitle;

  /// No description provided for @pricingNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Customer details, color notes, exceptions, delivery notes...'**
  String get pricingNotesHint;

  /// No description provided for @finalCostOverrideLabel.
  ///
  /// In en, this message translates to:
  /// **'Final Cost Override'**
  String get finalCostOverrideLabel;

  /// No description provided for @pricingFinalCostOverrideSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to use the computed total, or enter a final custom value.'**
  String get pricingFinalCostOverrideSubtitle;

  /// No description provided for @finalCostOverrideHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to use computed total'**
  String get finalCostOverrideHint;

  /// No description provided for @pricingSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Pricing Summary'**
  String get pricingSummaryTitle;

  /// No description provided for @pricingSummarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Live breakdown before saving template or creating order.'**
  String get pricingSummarySubtitle;

  /// No description provided for @finalCostLabel.
  ///
  /// In en, this message translates to:
  /// **'Final Cost'**
  String get finalCostLabel;

  /// No description provided for @computedTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Computed Total'**
  String get computedTotalLabel;

  /// No description provided for @chooseCombinationMessage.
  ///
  /// In en, this message translates to:
  /// **'Choose a full combination to fetch base cost.'**
  String get chooseCombinationMessage;

  /// No description provided for @baseCostLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load base cost.'**
  String get baseCostLoadError;

  /// No description provided for @noAccessoriesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No matching accessories available.'**
  String get noAccessoriesAvailable;

  /// No description provided for @noAdditionsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No matching handmade additions available.'**
  String get noAdditionsAvailable;

  /// No description provided for @noBasePriceFound.
  ///
  /// In en, this message translates to:
  /// **'No base price found for this combination. Add it first from Pricing Setup.'**
  String get noBasePriceFound;

  /// No description provided for @completePricingFieldsMessage.
  ///
  /// In en, this message translates to:
  /// **'Complete pricing fields, add notes, and ensure base price exists first.'**
  String get completePricingFieldsMessage;

  /// No description provided for @templateSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Template saved successfully'**
  String get templateSavedSuccess;

  /// No description provided for @templateSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save template.'**
  String get templateSaveError;

  /// No description provided for @orderCreatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Order created successfully'**
  String get orderCreatedSuccess;

  /// No description provided for @orderCreateError.
  ///
  /// In en, this message translates to:
  /// **'Could not create order.'**
  String get orderCreateError;

  /// No description provided for @saveTemplateButton.
  ///
  /// In en, this message translates to:
  /// **'Save Template'**
  String get saveTemplateButton;

  /// No description provided for @createOrderButton.
  ///
  /// In en, this message translates to:
  /// **'Create Order'**
  String get createOrderButton;

  /// No description provided for @savingButton.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get savingButton;

  /// No description provided for @saveTemplateDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Save Template'**
  String get saveTemplateDialogTitle;

  /// No description provided for @templateNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Template Name'**
  String get templateNameLabel;

  /// No description provided for @templateNameHint.
  ///
  /// In en, this message translates to:
  /// **'Example: Medium Bag - Cotton'**
  String get templateNameHint;

  /// No description provided for @cancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// No description provided for @saveButton.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveButton;

  /// No description provided for @searchOrdersLabel.
  ///
  /// In en, this message translates to:
  /// **'Search Orders'**
  String get searchOrdersLabel;

  /// No description provided for @searchOrdersHint.
  ///
  /// In en, this message translates to:
  /// **'Search by description, notes, product, size, actor...'**
  String get searchOrdersHint;

  /// No description provided for @filtersTitle.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filtersTitle;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @clearFiltersButton.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearFiltersButton;

  /// No description provided for @applyFiltersButton.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyFiltersButton;

  /// No description provided for @activeFiltersTitle.
  ///
  /// In en, this message translates to:
  /// **'Active Filters'**
  String get activeFiltersTitle;

  /// No description provided for @sourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get sourceLabel;

  /// No description provided for @sourceManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get sourceManual;

  /// No description provided for @sourcePricing.
  ///
  /// In en, this message translates to:
  /// **'Pricing'**
  String get sourcePricing;

  /// No description provided for @sourceTemplate.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get sourceTemplate;

  /// No description provided for @paymentLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get paymentLabel;

  /// No description provided for @notPaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Not Paid'**
  String get notPaidLabel;

  /// No description provided for @depositLabel.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get depositLabel;

  /// No description provided for @paidLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paidLabel;

  /// No description provided for @orderStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Order Status'**
  String get orderStatusLabel;

  /// No description provided for @orderStatusNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get orderStatusNew;

  /// No description provided for @orderStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get orderStatusInProgress;

  /// No description provided for @orderStatusDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get orderStatusDone;

  /// No description provided for @orderStatusShipped.
  ///
  /// In en, this message translates to:
  /// **'Shipped'**
  String get orderStatusShipped;

  /// No description provided for @orderStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get orderStatusCancelled;

  /// No description provided for @noOrdersFound.
  ///
  /// In en, this message translates to:
  /// **'No orders found.'**
  String get noOrdersFound;

  /// No description provided for @noNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'No notes'**
  String get noNotesLabel;

  /// No description provided for @createManualOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Manual Order'**
  String get createManualOrderTitle;

  /// No description provided for @createManualOrderShort.
  ///
  /// In en, this message translates to:
  /// **'Manual Order'**
  String get createManualOrderShort;

  /// No description provided for @orderDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get orderDescriptionLabel;

  /// No description provided for @orderDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Example: Custom curtain with undecided color'**
  String get orderDescriptionHint;

  /// No description provided for @manualOrderNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Deposit details, customer requests, pending decisions...'**
  String get manualOrderNotesHint;

  /// No description provided for @manualOrderPriceHint.
  ///
  /// In en, this message translates to:
  /// **'Optional final cost'**
  String get manualOrderPriceHint;

  /// No description provided for @manualOrderValidationMessage.
  ///
  /// In en, this message translates to:
  /// **'Description is required.'**
  String get manualOrderValidationMessage;

  /// No description provided for @manualOrderCreatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Manual order created successfully'**
  String get manualOrderCreatedSuccess;

  /// No description provided for @manualOrderCreateError.
  ///
  /// In en, this message translates to:
  /// **'Could not create manual order.'**
  String get manualOrderCreateError;

  /// No description provided for @createButton.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get createButton;

  /// No description provided for @closeButton.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeButton;

  /// No description provided for @orderUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Order updated successfully'**
  String get orderUpdatedSuccess;

  /// No description provided for @orderUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Could not update order.'**
  String get orderUpdateError;

  /// No description provided for @fromDateLabel.
  ///
  /// In en, this message translates to:
  /// **'From Date'**
  String get fromDateLabel;

  /// No description provided for @toDateLabel.
  ///
  /// In en, this message translates to:
  /// **'To Date'**
  String get toDateLabel;

  /// No description provided for @minPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Min Price'**
  String get minPriceLabel;

  /// No description provided for @maxPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Max Price'**
  String get maxPriceLabel;

  /// No description provided for @priceHint.
  ///
  /// In en, this message translates to:
  /// **'Enter price'**
  String get priceHint;

  /// No description provided for @createdAtLabel.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get createdAtLabel;

  /// No description provided for @updatedAtLabel.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get updatedAtLabel;

  /// No description provided for @createdByLabel.
  ///
  /// In en, this message translates to:
  /// **'Created By'**
  String get createdByLabel;

  /// No description provided for @updatedByLabel.
  ///
  /// In en, this message translates to:
  /// **'Updated By'**
  String get updatedByLabel;

  /// No description provided for @byLabel.
  ///
  /// In en, this message translates to:
  /// **'By'**
  String get byLabel;

  /// No description provided for @editOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Order'**
  String get editOrderTitle;

  /// No description provided for @orderStructuredDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Structured Details'**
  String get orderStructuredDetailsTitle;

  /// No description provided for @orderMetadataTitle.
  ///
  /// In en, this message translates to:
  /// **'Order Metadata'**
  String get orderMetadataTitle;

  /// No description provided for @deleteOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Order'**
  String get deleteOrderTitle;

  /// No description provided for @deleteOrderMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this order?'**
  String get deleteOrderMessage;

  /// No description provided for @deleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteButton;

  /// No description provided for @orderDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Order deleted successfully'**
  String get orderDeletedSuccess;

  /// No description provided for @orderDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete order.'**
  String get orderDeleteError;

  /// No description provided for @searchMaterialsLabel.
  ///
  /// In en, this message translates to:
  /// **'Search Materials'**
  String get searchMaterialsLabel;

  /// No description provided for @searchMaterialsHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, type, color, unit...'**
  String get searchMaterialsHint;

  /// No description provided for @lowStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get lowStockLabel;

  /// No description provided for @outOfStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get outOfStockLabel;

  /// No description provided for @noMaterialsFound.
  ///
  /// In en, this message translates to:
  /// **'No materials found.'**
  String get noMaterialsFound;

  /// No description provided for @addMaterialButton.
  ///
  /// In en, this message translates to:
  /// **'Add Material'**
  String get addMaterialButton;

  /// No description provided for @editMaterialTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Material'**
  String get editMaterialTitle;

  /// No description provided for @materialNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Material Name'**
  String get materialNameLabel;

  /// No description provided for @materialNameHint.
  ///
  /// In en, this message translates to:
  /// **'Example: Cotton Thread'**
  String get materialNameHint;

  /// No description provided for @materialTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Material Type'**
  String get materialTypeLabel;

  /// No description provided for @materialTypeHint.
  ///
  /// In en, this message translates to:
  /// **'Example: Thread / Yarn / Beads'**
  String get materialTypeHint;

  /// No description provided for @colorLabel.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get colorLabel;

  /// No description provided for @colorHint.
  ///
  /// In en, this message translates to:
  /// **'Example: White'**
  String get colorHint;

  /// No description provided for @unitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unitLabel;

  /// No description provided for @unitHint.
  ///
  /// In en, this message translates to:
  /// **'Example: spool / ball / piece'**
  String get unitHint;

  /// No description provided for @currentStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Stock'**
  String get currentStockLabel;

  /// No description provided for @minStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Minimum Stock'**
  String get minStockLabel;

  /// No description provided for @shortageAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Shortage Amount'**
  String get shortageAmountLabel;

  /// No description provided for @addStockTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Stock'**
  String get addStockTitle;

  /// No description provided for @removeStockTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Stock'**
  String get removeStockTitle;

  /// No description provided for @setStockTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Exact Stock'**
  String get setStockTitle;

  /// No description provided for @quantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantityLabel;

  /// No description provided for @invalidQuantityMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid quantity.'**
  String get invalidQuantityMessage;

  /// No description provided for @materialValidationMessage.
  ///
  /// In en, this message translates to:
  /// **'Complete all required material fields correctly.'**
  String get materialValidationMessage;

  /// No description provided for @materialSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save material.'**
  String get materialSaveError;

  /// No description provided for @deleteMaterialTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Material'**
  String get deleteMaterialTitle;

  /// No description provided for @deleteMaterialMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this material?'**
  String get deleteMaterialMessage;

  /// No description provided for @materialDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete material.'**
  String get materialDeleteError;

  /// No description provided for @setStockShort.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get setStockShort;

  /// No description provided for @profileNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter owner name'**
  String get profileNameHint;

  /// No description provided for @profileEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Enter owner email'**
  String get profileEmailHint;

  /// No description provided for @saveProfileButton.
  ///
  /// In en, this message translates to:
  /// **'Save Profile'**
  String get saveProfileButton;

  /// No description provided for @profileValidationMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid name and email.'**
  String get profileValidationMessage;

  /// No description provided for @profileSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Profile saved successfully'**
  String get profileSavedSuccess;

  /// No description provided for @biometricSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Biometric Security'**
  String get biometricSectionTitle;

  /// No description provided for @biometricSupportedLabel.
  ///
  /// In en, this message translates to:
  /// **'Device Support'**
  String get biometricSupportedLabel;

  /// No description provided for @biometricEnrolledLabel.
  ///
  /// In en, this message translates to:
  /// **'Enrolled Biometrics'**
  String get biometricEnrolledLabel;

  /// No description provided for @biometricTypesLabel.
  ///
  /// In en, this message translates to:
  /// **'Available Types'**
  String get biometricTypesLabel;

  /// No description provided for @supportedLabel.
  ///
  /// In en, this message translates to:
  /// **'Supported'**
  String get supportedLabel;

  /// No description provided for @notSupportedLabel.
  ///
  /// In en, this message translates to:
  /// **'Not Supported'**
  String get notSupportedLabel;

  /// No description provided for @enrolledLabel.
  ///
  /// In en, this message translates to:
  /// **'Enrolled'**
  String get enrolledLabel;

  /// No description provided for @notEnrolledLabel.
  ///
  /// In en, this message translates to:
  /// **'Not Enrolled'**
  String get notEnrolledLabel;

  /// No description provided for @noneLabel.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get noneLabel;

  /// No description provided for @enableBiometricLabel.
  ///
  /// In en, this message translates to:
  /// **'Enable Biometric'**
  String get enableBiometricLabel;

  /// No description provided for @enableBiometricSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use device authentication for secure access checks.'**
  String get enableBiometricSubtitle;

  /// No description provided for @biometricEnableReason.
  ///
  /// In en, this message translates to:
  /// **'Confirm biometric security for this app'**
  String get biometricEnableReason;

  /// No description provided for @biometricEnabledSuccess.
  ///
  /// In en, this message translates to:
  /// **'Biometric has been enabled'**
  String get biometricEnabledSuccess;

  /// No description provided for @biometricDisabledSuccess.
  ///
  /// In en, this message translates to:
  /// **'Biometric has been disabled'**
  String get biometricDisabledSuccess;

  /// No description provided for @biometricEnableFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not enable biometric on this device'**
  String get biometricEnableFailed;

  /// No description provided for @refreshBiometricButton.
  ///
  /// In en, this message translates to:
  /// **'Refresh Status'**
  String get refreshBiometricButton;

  /// No description provided for @testBiometricButton.
  ///
  /// In en, this message translates to:
  /// **'Test Biometric'**
  String get testBiometricButton;

  /// No description provided for @biometricTestReason.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to test biometric access'**
  String get biometricTestReason;

  /// No description provided for @biometricTestSuccess.
  ///
  /// In en, this message translates to:
  /// **'Biometric test succeeded'**
  String get biometricTestSuccess;

  /// No description provided for @biometricTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Biometric test failed'**
  String get biometricTestFailed;

  /// No description provided for @appDataSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'App Data'**
  String get appDataSectionTitle;

  /// No description provided for @appDataSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reset local settings only. Orders, materials, templates, and pricing data stay untouched.'**
  String get appDataSectionSubtitle;

  /// No description provided for @resetSettingsButton.
  ///
  /// In en, this message translates to:
  /// **'Reset Settings'**
  String get resetSettingsButton;

  /// No description provided for @resetSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Settings'**
  String get resetSettingsTitle;

  /// No description provided for @resetSettingsMessage.
  ///
  /// In en, this message translates to:
  /// **'This resets profile, theme, language, and biometric preference to defaults. Continue?'**
  String get resetSettingsMessage;

  /// No description provided for @resetButton.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetButton;

  /// No description provided for @resetSettingsSuccess.
  ///
  /// In en, this message translates to:
  /// **'Settings reset successfully'**
  String get resetSettingsSuccess;

  /// No description provided for @syncNowButton.
  ///
  /// In en, this message translates to:
  /// **'Sync Now'**
  String get syncNowButton;

  /// No description provided for @syncingButton.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get syncingButton;

  /// No description provided for @materialsSyncSuccess.
  ///
  /// In en, this message translates to:
  /// **'Materials synced successfully'**
  String get materialsSyncSuccess;

  /// No description provided for @materialsSyncError.
  ///
  /// In en, this message translates to:
  /// **'Could not sync materials'**
  String get materialsSyncError;

  /// No description provided for @globalSyncSuccess.
  ///
  /// In en, this message translates to:
  /// **'All data synced successfully'**
  String get globalSyncSuccess;

  /// No description provided for @globalSyncError.
  ///
  /// In en, this message translates to:
  /// **'Could not sync all data'**
  String get globalSyncError;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
