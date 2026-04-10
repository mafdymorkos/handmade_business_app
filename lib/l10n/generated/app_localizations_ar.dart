// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'مشروع الهاند ميد';

  @override
  String get homeTitle => 'الرئيسية';

  @override
  String get pricingTitle => 'التسعير';

  @override
  String get templatesTitle => 'القوالب';

  @override
  String get ordersTitle => 'الطلبات';

  @override
  String get materialsTitle => 'الخامات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get profileSectionTitle => 'الملف الشخصي';

  @override
  String get preferencesSectionTitle => 'التفضيلات';

  @override
  String get nameLabel => 'الاسم';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get themeLabel => 'الثيم';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get biometricLabel => 'البصمة';

  @override
  String get ownerName => 'المالك';

  @override
  String get ownerEmail => 'owner@example.com';

  @override
  String get biometricOff => 'مغلق';

  @override
  String get themeSystem => 'تلقائي';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get languageEnglish => 'الإنجليزية';

  @override
  String get languageArabic => 'العربية';

  @override
  String get settingsModuleLater => 'استكمال الإعدادات سيكون في المرحلة 8';

  @override
  String get pricingBasicSelectionTitle => 'الاختيار الأساسي';

  @override
  String get pricingBasicSelectionSubtitle =>
      'اختر التركيبة الدقيقة للتسعير. هذا هو ما يحدد التكلفة الأساسية.';

  @override
  String get productTypeLabel => 'نوع المنتج';

  @override
  String get sizeLabel => 'المقاس';

  @override
  String get threadTypeLabel => 'نوع الخيط';

  @override
  String get baseCostLabel => 'التكلفة الأساسية';

  @override
  String get baseCostTimesCount => 'التكلفة الأساسية × عدد الخيوط';

  @override
  String get threadCountLabel => 'عدد الخيوط';

  @override
  String get pricingThreadCountSubtitle =>
      'يتم ضرب التكلفة الأساسية في عدد الخيوط قبل الإضافات.';

  @override
  String get accessoriesLabel => 'الإكسسوارات';

  @override
  String get pricingAccessoriesSubtitle =>
      'إكسسوارات اختيارية مدفوعة لهذا المنتج.';

  @override
  String get additionsLabel => 'الإضافات اليدوية';

  @override
  String get pricingAdditionsSubtitle =>
      'إضافات يدوية مدفوعة مثل الوردة أو التطريز.';

  @override
  String get manualAdjustmentLabel => 'تعديل يدوي';

  @override
  String get pricingManualAdjustmentSubtitle =>
      'استخدم قيمة موجبة أو سالبة للحالات الواقعية الخاصة.';

  @override
  String get manualAdjustmentHint => 'مثال: 20 أو -10';

  @override
  String get notesLabel => 'ملاحظات';

  @override
  String get pricingNotesSubtitle =>
      'الملاحظات مهمة دائمًا. اكتب هنا أي تفاصيل مخصصة.';

  @override
  String get pricingNotesHint =>
      'تفاصيل العميل، اللون، الاستثناءات، ملاحظات التسليم...';

  @override
  String get finalCostOverrideLabel => 'تعديل السعر النهائي';

  @override
  String get pricingFinalCostOverrideSubtitle =>
      'اتركه فارغًا لاستخدام الناتج المحسوب، أو أدخل سعرًا نهائيًا مخصصًا.';

  @override
  String get finalCostOverrideHint => 'اتركه فارغًا لاستخدام الناتج المحسوب';

  @override
  String get pricingSummaryTitle => 'ملخص التسعير';

  @override
  String get pricingSummarySubtitle =>
      'تفصيل مباشر قبل حفظ القالب أو إنشاء الطلب.';

  @override
  String get finalCostLabel => 'السعر النهائي';

  @override
  String get computedTotalLabel => 'الإجمالي المحسوب';

  @override
  String get chooseCombinationMessage =>
      'اختر تركيبة كاملة للحصول على التكلفة الأساسية.';

  @override
  String get baseCostLoadError => 'تعذر تحميل التكلفة الأساسية.';

  @override
  String get noAccessoriesAvailable => 'لا توجد إكسسوارات متاحة لهذه التركيبة.';

  @override
  String get noAdditionsAvailable =>
      'لا توجد إضافات يدوية متاحة لهذه التركيبة.';

  @override
  String get noBasePriceFound =>
      'لا توجد تكلفة أساسية لهذه التركيبة. أضفها أولاً من إعدادات التسعير.';

  @override
  String get completePricingFieldsMessage =>
      'أكمل حقول التسعير، وأضف ملاحظات، وتأكد من وجود تكلفة أساسية أولاً.';

  @override
  String get templateSavedSuccess => 'تم حفظ القالب بنجاح';

  @override
  String get templateSaveError => 'تعذر حفظ القالب.';

  @override
  String get orderCreatedSuccess => 'تم إنشاء الطلب بنجاح';

  @override
  String get orderCreateError => 'تعذر إنشاء الطلب.';

  @override
  String get saveTemplateButton => 'حفظ قالب';

  @override
  String get createOrderButton => 'إنشاء طلب';

  @override
  String get savingButton => 'جارٍ الحفظ...';

  @override
  String get saveTemplateDialogTitle => 'حفظ قالب';

  @override
  String get templateNameLabel => 'اسم القالب';

  @override
  String get templateNameHint => 'مثال: شنطة متوسطة - قطن';

  @override
  String get cancelButton => 'إلغاء';

  @override
  String get saveButton => 'حفظ';

  @override
  String get searchOrdersLabel => 'البحث في الطلبات';

  @override
  String get searchOrdersHint =>
      'ابحث بالوصف أو الملاحظات أو المنتج أو المقاس أو المنفذ...';

  @override
  String get filtersTitle => 'الفلاتر';

  @override
  String get filterAll => 'الكل';

  @override
  String get clearFiltersButton => 'مسح';

  @override
  String get applyFiltersButton => 'تطبيق';

  @override
  String get activeFiltersTitle => 'الفلاتر المفعلة';

  @override
  String get sourceLabel => 'المصدر';

  @override
  String get sourceManual => 'يدوي';

  @override
  String get sourcePricing => 'تسعير';

  @override
  String get sourceTemplate => 'قالب';

  @override
  String get paymentLabel => 'الدفع';

  @override
  String get notPaidLabel => 'غير مدفوع';

  @override
  String get depositLabel => 'عربون';

  @override
  String get paidLabel => 'مدفوع';

  @override
  String get orderStatusLabel => 'حالة الطلب';

  @override
  String get orderStatusNew => 'جديد';

  @override
  String get orderStatusInProgress => 'قيد التنفيذ';

  @override
  String get orderStatusDone => 'تم';

  @override
  String get orderStatusShipped => 'تم الشحن';

  @override
  String get orderStatusCancelled => 'ملغي';

  @override
  String get noOrdersFound => 'لا توجد طلبات.';

  @override
  String get noNotesLabel => 'لا توجد ملاحظات';

  @override
  String get createManualOrderTitle => 'إنشاء طلب يدوي';

  @override
  String get createManualOrderShort => 'طلب يدوي';

  @override
  String get orderDescriptionLabel => 'الوصف';

  @override
  String get orderDescriptionHint => 'مثال: ستارة مخصصة واللون لم يُحدد بعد';

  @override
  String get manualOrderNotesHint =>
      'تفاصيل العربون، طلبات العميل، القرارات المؤجلة...';

  @override
  String get manualOrderPriceHint => 'سعر نهائي اختياري';

  @override
  String get manualOrderValidationMessage => 'الوصف مطلوب.';

  @override
  String get manualOrderCreatedSuccess => 'تم إنشاء الطلب اليدوي بنجاح';

  @override
  String get manualOrderCreateError => 'تعذر إنشاء الطلب اليدوي.';

  @override
  String get createButton => 'إنشاء';

  @override
  String get closeButton => 'إغلاق';

  @override
  String get orderUpdatedSuccess => 'تم تحديث الطلب بنجاح';

  @override
  String get orderUpdateError => 'تعذر تحديث الطلب.';

  @override
  String get fromDateLabel => 'من تاريخ';

  @override
  String get toDateLabel => 'إلى تاريخ';

  @override
  String get minPriceLabel => 'أقل سعر';

  @override
  String get maxPriceLabel => 'أعلى سعر';

  @override
  String get priceHint => 'أدخل السعر';

  @override
  String get createdAtLabel => 'تاريخ الإنشاء';

  @override
  String get updatedAtLabel => 'تاريخ التعديل';

  @override
  String get createdByLabel => 'تم الإنشاء بواسطة';

  @override
  String get updatedByLabel => 'تم التعديل بواسطة';

  @override
  String get byLabel => 'بواسطة';

  @override
  String get editOrderTitle => 'تعديل الطلب';

  @override
  String get orderStructuredDetailsTitle => 'تفاصيل الطلب';

  @override
  String get orderMetadataTitle => 'بيانات التتبع';

  @override
  String get deleteOrderTitle => 'حذف الطلب';

  @override
  String get deleteOrderMessage => 'هل أنت متأكد أنك تريد حذف هذا الطلب؟';

  @override
  String get deleteButton => 'حذف';

  @override
  String get orderDeletedSuccess => 'تم حذف الطلب بنجاح';

  @override
  String get orderDeleteError => 'تعذر حذف الطلب.';

  @override
  String get searchMaterialsLabel => 'البحث في الخامات';

  @override
  String get searchMaterialsHint =>
      'ابحث بالاسم أو النوع أو اللون أو الوحدة...';

  @override
  String get lowStockLabel => 'مخزون منخفض';

  @override
  String get outOfStockLabel => 'نفدت الكمية';

  @override
  String get noMaterialsFound => 'لا توجد خامات.';

  @override
  String get addMaterialButton => 'إضافة خامة';

  @override
  String get editMaterialTitle => 'تعديل الخامة';

  @override
  String get materialNameLabel => 'اسم الخامة';

  @override
  String get materialNameHint => 'مثال: خيط قطن';

  @override
  String get materialTypeLabel => 'نوع الخامة';

  @override
  String get materialTypeHint => 'مثال: خيط / صوف / خرز';

  @override
  String get colorLabel => 'اللون';

  @override
  String get colorHint => 'مثال: أبيض';

  @override
  String get unitLabel => 'الوحدة';

  @override
  String get unitHint => 'مثال: بكرة / كرة / قطعة';

  @override
  String get currentStockLabel => 'المخزون الحالي';

  @override
  String get minStockLabel => 'الحد الأدنى';

  @override
  String get shortageAmountLabel => 'كمية النقص';

  @override
  String get addStockTitle => 'إضافة مخزون';

  @override
  String get removeStockTitle => 'سحب من المخزون';

  @override
  String get setStockTitle => 'تحديد المخزون';

  @override
  String get quantityLabel => 'الكمية';

  @override
  String get invalidQuantityMessage => 'أدخل كمية صحيحة.';

  @override
  String get materialValidationMessage =>
      'أكمل بيانات الخامة المطلوبة بشكل صحيح.';

  @override
  String get materialSaveError => 'تعذر حفظ الخامة.';

  @override
  String get deleteMaterialTitle => 'حذف الخامة';

  @override
  String get deleteMaterialMessage => 'هل أنت متأكد أنك تريد حذف هذه الخامة؟';

  @override
  String get materialDeleteError => 'تعذر حذف الخامة.';

  @override
  String get setStockShort => 'تحديد';

  @override
  String get profileNameHint => 'أدخل اسم المالك';

  @override
  String get profileEmailHint => 'أدخل البريد الإلكتروني';

  @override
  String get saveProfileButton => 'حفظ الملف';

  @override
  String get profileValidationMessage =>
      'أدخل اسمًا وبريدًا إلكترونيًا صحيحين.';

  @override
  String get profileSavedSuccess => 'تم حفظ الملف بنجاح';

  @override
  String get biometricSectionTitle => 'الأمان بالبصمة';

  @override
  String get biometricSupportedLabel => 'دعم الجهاز';

  @override
  String get biometricEnrolledLabel => 'البصمات المسجلة';

  @override
  String get biometricTypesLabel => 'الأنواع المتاحة';

  @override
  String get supportedLabel => 'مدعوم';

  @override
  String get notSupportedLabel => 'غير مدعوم';

  @override
  String get enrolledLabel => 'مسجل';

  @override
  String get notEnrolledLabel => 'غير مسجل';

  @override
  String get noneLabel => 'لا يوجد';

  @override
  String get enableBiometricLabel => 'تفعيل البصمة';

  @override
  String get enableBiometricSubtitle =>
      'استخدم مصادقة الجهاز لفحوصات الوصول الآمنة.';

  @override
  String get biometricEnableReason => 'أكد تفعيل الأمان بالبصمة لهذا التطبيق';

  @override
  String get biometricEnabledSuccess => 'تم تفعيل البصمة بنجاح';

  @override
  String get biometricDisabledSuccess => 'تم إيقاف البصمة';

  @override
  String get biometricEnableFailed => 'تعذر تفعيل البصمة على هذا الجهاز';

  @override
  String get refreshBiometricButton => 'تحديث الحالة';

  @override
  String get testBiometricButton => 'اختبار البصمة';

  @override
  String get biometricTestReason => 'قم بالمصادقة لاختبار الوصول بالبصمة';

  @override
  String get biometricTestSuccess => 'نجح اختبار البصمة';

  @override
  String get biometricTestFailed => 'فشل اختبار البصمة';

  @override
  String get appDataSectionTitle => 'بيانات التطبيق';

  @override
  String get appDataSectionSubtitle =>
      'إعادة ضبط الإعدادات المحلية فقط. الطلبات والخامات والقوالب وبيانات التسعير لن تتأثر.';

  @override
  String get resetSettingsButton => 'إعادة ضبط الإعدادات';

  @override
  String get resetSettingsTitle => 'إعادة ضبط الإعدادات';

  @override
  String get resetSettingsMessage =>
      'سيتم إعادة الملف الشخصي والثيم واللغة وتفضيل البصمة إلى القيم الافتراضية. هل تريد المتابعة؟';

  @override
  String get resetButton => 'إعادة ضبط';

  @override
  String get resetSettingsSuccess => 'تمت إعادة ضبط الإعدادات بنجاح';

  @override
  String get syncNowButton => 'مزامنة الآن';

  @override
  String get syncingButton => 'جارٍ المزامنة...';

  @override
  String get materialsSyncSuccess => 'تمت مزامنة الخامات بنجاح';

  @override
  String get materialsSyncError => 'تعذرت مزامنة الخامات';

  @override
  String get globalSyncSuccess => 'تمت مزامنة كل البيانات بنجاح';

  @override
  String get globalSyncError => 'تعذرت مزامنة كل البيانات';
}
