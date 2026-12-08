// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class L10nFa extends L10n {
  L10nFa([String locale = 'fa']) : super(locale);

  @override
  String get researchPairs => 'جفت‌های مجاز پژوهش';

  @override
  String get researchCapabilitiesLoading =>
      'در حال دریافت قابلیت‌های پژوهش از موتور…';

  @override
  String get researchCapabilitiesMissing =>
      'قابلیت‌های پژوهش دریافت نشد؛ اتصال و نسخهٔ موتور را بررسی کنید.';

  @override
  String get researchScopeHelp =>
      'اجرا فقط برای جفت‌هایی فعال است که موتور پشتیبانی آن‌ها را تأیید کرده است.';

  @override
  String get researchDatasetsEmpty =>
      'نسخهٔ دادهٔ مجاز برای پژوهش موجود نیست؛ دادهٔ یک جفت پشتیبانی‌شده را وارد کنید.';

  @override
  String get datasetSearch => 'جست‌وجوی نماد، تایم‌فریم یا شناسهٔ دیتاست';

  @override
  String get datasetNoSearchResults => 'نسخه‌ای با این جست‌وجو پیدا نشد.';

  @override
  String get pnlCalculating => 'در حال محاسبه با ورودی‌های فعلی…';

  @override
  String get pnlCheckInputs =>
      'ورودی‌ها را کامل و معتبر کنید تا نتیجهٔ تازه محاسبه شود.';

  @override
  String get appTitle => 'آزمایشگاه الگوریتم';

  @override
  String get appSubtitle => 'Trading Research Lab';

  @override
  String get navHome => 'خانه';

  @override
  String get navGroupResearch => 'پژوهش';

  @override
  String get navLibrary => 'کتابخانه الگوریتم';

  @override
  String get navBuilder => 'ساخت آزمایش';

  @override
  String get navQueue => 'صف اجرا و جست‌وجو';

  @override
  String get navReports => 'گزارش‌ها';

  @override
  String get navCompare => 'مقایسه';

  @override
  String get navPnl => 'ماشین‌حساب سود و زیان';

  @override
  String get navGroupLearning => 'یادگیری';

  @override
  String get navLearning => 'چرخه یادگیری';

  @override
  String get navChart => 'نمودار';

  @override
  String get navData => 'داده';

  @override
  String get navMarket => 'دیدبان بازار';

  @override
  String get navPaper => 'حساب مجازی';

  @override
  String get navDailyReview => 'مرور روزانه';

  @override
  String get screenDailyReviewSub =>
      'موقعیت‌های مجازی، فرصت‌ها، اجرای سایه و رویدادهای ثبت‌شدهٔ امروز';

  @override
  String get dailyReviewLoading => 'در حال دریافت مرور روزانه…';

  @override
  String get dailyReviewRefresh => 'به‌روزرسانی مرور';

  @override
  String get dailyReviewDay => 'روز مرور';

  @override
  String get dailyReviewAsOf => 'زمان دریافت داده';

  @override
  String get dailyReviewReminder => 'یادآوری مرور روزانه در برنامه';

  @override
  String get dailyReviewPending => 'مرور امروز در انتظار بررسی است';

  @override
  String get dailyReviewMarkRead => 'ثبت پایان مرور امروز';

  @override
  String get dailyReviewRead => 'مرور امروز ثبت شد';

  @override
  String get dailyReviewNoPaper =>
      'برای این محیط هنوز حساب مجازی ساخته نشده است.';

  @override
  String get dailyReviewNoPositions => 'موقعیت بازی ثبت نشده است.';

  @override
  String get dailyReviewConcentration => 'تمرکز موقعیت‌های باز';

  @override
  String get dailyReviewExposureHelp =>
      'سهم هر نماد از ارزش بازار همهٔ موقعیت‌های باز حساب مجازی';

  @override
  String get dailyReviewExposureUnavailable =>
      'برای محاسبهٔ سهم نمادها، قیمت تازهٔ همهٔ موقعیت‌ها و ارزش کل مثبت لازم است.';

  @override
  String get dailyReviewOpenWindow => 'فرصت‌های در مهلت امروز';

  @override
  String get dailyReviewExpired => 'فرصت‌های منقضی‌شدهٔ امروز';

  @override
  String get dailyReviewNoOpportunities => 'فرصتی برای این وضعیت ثبت نشده است.';

  @override
  String dailyReviewPreviewCount(int shown, String total) {
    return 'نمایش $shown مورد از $total فرصت';
  }

  @override
  String get dailyReviewUnverified => 'اعتبار فرصت نیاز به دادهٔ تازه دارد';

  @override
  String get dailyReviewExpiredStatus => 'منقضی‌شده';

  @override
  String get dailyReviewShadow => 'استراتژی تحت بررسی';

  @override
  String get dailyReviewOpenShadow => 'مشاهدهٔ اجرای سایه';

  @override
  String get dailyReviewEvents => 'رویدادهای کیفیت داده';

  @override
  String get dailyReviewNoEvents =>
      'امروز برای نمادهای مرتبط رویداد کیفیت داده‌ای ثبت نشده است.';

  @override
  String get dailyReviewNext => 'ادامهٔ بررسی';

  @override
  String get dailyReviewCheckPositions => 'بررسی موقعیت‌ها و وضعیت حساب مجازی';

  @override
  String get dailyReviewCheckMarket => 'بررسی فرصت‌ها در دیدبان بازار';

  @override
  String get dailyReviewCheckData => 'بررسی کیفیت دادهٔ نمادها';

  @override
  String get navShadow => 'اجرای سایه';

  @override
  String get screenShadowSub =>
      'مقایسهٔ آینده‌نگر سیاست پایه، فیلتر ورود AI و مسیر اختیاری تصمیم کاربر';

  @override
  String get shadowStart => 'اجرای سایهٔ جدید';

  @override
  String get shadowStartHelp =>
      'نماد و نسخهٔ دارای بک‌تست ساعتی را انتخاب کنید. سرمایه و هزینه‌ها از همان گزارش ثبت می‌شوند. اجرا از ساعت کامل بعدی به مدت ۷ روز نمونه می‌گیرد و برای سیگنال‌های ورود از سهمیهٔ روزانهٔ دستیار استفاده می‌کند.';

  @override
  String get shadowLoading => 'در حال دریافت وضعیت اجرای سایه…';

  @override
  String get shadowEmpty => 'هنوز اجرای سایه‌ای ثبت نشده است.';

  @override
  String get shadowProviderUnavailable =>
      'برای ثبت اجرای تازه، جریان بازار و دستیار را در موتور فعال کنید.';

  @override
  String get shadowRegister => 'ثبت اجرای آینده‌نگر';

  @override
  String get shadowRegistering => 'در حال ثبت اجرا…';

  @override
  String get shadowStop => 'توقف اجرا';

  @override
  String get shadowStopConfirm =>
      'با توقف، نمونه‌برداری آینده پایان می‌یابد و نتایج ثبت‌شده برای مرور در دسترس می‌مانند.';

  @override
  String get shadowAssumptions => 'فرض‌های ثبت‌شدهٔ اجرا';

  @override
  String get shadowRegisteredAt => 'زمان ثبت اجرا';

  @override
  String get shadowWindow => 'بازهٔ ثبت‌شده';

  @override
  String get shadowFillAssumption =>
      'تصمیم مشترک دو دقیقه بعد از بسته‌شدن کندل ساعتی ثبت می‌شود. اجرای فرضی از اولین بازشدن مجاز بعد از تصمیم استفاده می‌کند. فیلتر AI فقط ورود را بررسی می‌کند.';

  @override
  String get shadowAwaiting =>
      'نتیجهٔ مقایسه پس از نخستین کندل کامل و رسیدن به زمان تصمیم مشترک نمایش داده می‌شود.';

  @override
  String get shadowResults => 'نتیجهٔ شبیه‌سازی';

  @override
  String get shadowBaseline => 'سیاست پایه';

  @override
  String get shadowAi => 'فیلتر AI';

  @override
  String get shadowEntries => 'ورودهای شبیه‌سازی‌شده';

  @override
  String shadowCommonHours(int hours) {
    return 'نمونهٔ مشترک $hours کندل ساعتی';
  }

  @override
  String shadowUsage(String input, String output) {
    return 'مصرف مدل $input توکن ورودی و $output توکن خروجی';
  }

  @override
  String get shadowObservations => 'شواهد کندل و تصمیم فیلتر';

  @override
  String get shadowDecisionAt => 'زمان تصمیم مشترک';

  @override
  String get shadowGateAt => 'زمان پاسخ فیلتر';

  @override
  String get shadowActive => 'اجرای فعال';

  @override
  String get shadowComplete => 'دوره کامل شد';

  @override
  String get shadowStopped => 'متوقف‌شده';

  @override
  String get shadowGap => 'پایان نمونه‌برداری به‌دلیل وقفهٔ داده';

  @override
  String get shadowBuildChanged =>
      'پایان نمونه‌برداری به‌دلیل تغییر نسخهٔ موتور یا سیاست';

  @override
  String get shadowNoSignal => 'بدون سیگنال ورود';

  @override
  String get shadowPending => 'در حال بررسی';

  @override
  String get shadowAllow => 'ورود مجاز';

  @override
  String get shadowBlock => 'ورود رد شد';

  @override
  String get shadowGateUnavailable => 'فیلتر در دسترس نبود و ورود انجام نشد';

  @override
  String get shadowUserTrack => 'مسیر کاربر';

  @override
  String get shadowUserTrackEnable => 'فعال‌کردن مسیر تصمیم کاربر';

  @override
  String get shadowUserTrackHelp =>
      'برای هر سیگنال، اجازه یا رد ورود را تا زمان تصمیم مشترک ثبت کنید. در صورت بی‌پاسخ ماندن، مسیر کاربر از آن ورود می‌گذرد.';

  @override
  String get shadowUserDecisionTitle => 'تصمیم کاربر برای سیگنال';

  @override
  String get shadowUserDecisionHelp =>
      'تصمیم شما به مسیر شبیه‌سازی کاربر اعمال می‌شود.';

  @override
  String get shadowUserDeadline => 'مهلت ثبت';

  @override
  String get shadowUserAllow => 'اجازهٔ ورود در مسیر کاربر';

  @override
  String get shadowUserSkip => 'رد ورود در مسیر کاربر';

  @override
  String get shadowUserConfirm =>
      'اولین تصمیم ثبت‌شده برای همین سیگنال اعمال می‌شود و قطعی است.';

  @override
  String get shadowUserRecorded => 'تصمیم ثبت شد.';

  @override
  String get shadowUserOpen => 'منتظر تصمیم کاربر';

  @override
  String get shadowUserUnanswered => 'مهلت بسته شد؛ بدون تصمیم';

  @override
  String get shadowComparisonHelp =>
      'اختلاف‌ها به همین شبیه‌سازی و نمونهٔ مشترک تعلق دارند. شمار تصمیم‌ها بر اساس کندل سیگنال است.';

  @override
  String shadowSmallSample(int minimum) {
    return 'دست‌کم یک مسیر کمتر از $minimum معاملهٔ بسته دارد. نتیجهٔ این نمونه محدود است.';
  }

  @override
  String get shadowPnlDelta => 'اختلاف سود خالص با پایه';

  @override
  String get shadowReturnDelta => 'اختلاف بازده با پایه';

  @override
  String get shadowPercentagePoints => 'واحد درصد';

  @override
  String get shadowSharedEntries => 'تصمیم ورود مشترک با پایه';

  @override
  String get shadowBaselineOnlyEntries => 'تصمیم ورود فقط در پایه';

  @override
  String get shadowTrackOnlyEntries => 'تصمیم ورود فقط در این مسیر';

  @override
  String get shadowDailyPnl => 'سود خالص در بازه‌های ۲۴ساعته';

  @override
  String get shadowPeriodStart => 'شروع بازه';

  @override
  String get shadowPeriodHours => 'تعداد کندل‌های مشاهده‌شده';

  @override
  String get shadowOperationalCost => 'برآورد هزینهٔ عملیاتی مدل';

  @override
  String shadowModelAttempts(int attempts) {
    return '$attempts تلاش مدل';
  }

  @override
  String get shadowCostUnavailable => 'برآورد هزینه در دسترس نیست.';

  @override
  String shadowMissingUsage(int count) {
    return 'مصرف کامل $count تلاش در دسترس نیست. هزینه بر پایهٔ مصرف ثبت‌شده است.';
  }

  @override
  String get shadowInputRate => 'نرخ هر میلیون توکن ورودی';

  @override
  String get shadowOutputRate => 'نرخ هر میلیون توکن خروجی';

  @override
  String get shadowExecutionEvidence => 'زمان پرشدن ورود در مسیرها';

  @override
  String get shadowUnfilled => 'تصمیم ورود ثبت شد؛ بدون پرشدن';

  @override
  String get screenPaperSub => 'موجودی USDT و حدود ریسک معاملات آزمایشی اسپات';

  @override
  String get paperLoading => 'در حال دریافت حساب مجازی…';

  @override
  String get paperCreateAccount => 'ایجاد حساب مجازی';

  @override
  String get paperInitialCapital => 'سرمایهٔ مجازی اولیه';

  @override
  String get paperMaxLoss => 'حد زیان هر معامله';

  @override
  String get paperMaxOpenLoss => 'حد مجموع ریسک باز';

  @override
  String get paperMaxExposure => 'حد ارزش موقعیت‌های اسپات';

  @override
  String get paperAvailable => 'موجودی آزاد';

  @override
  String get paperReserved => 'موجودی رزروشده';

  @override
  String get paperEquity => 'ارزش حساب';

  @override
  String get paperReviewOpportunity => 'برنامهٔ معاملهٔ مجازی';

  @override
  String get paperBuildPlan => 'محاسبه و مرور برنامه';

  @override
  String get paperPlanLoading => 'در حال دریافت برنامه…';

  @override
  String get paperPlanTitle => 'مرور برنامهٔ معاملهٔ مجازی';

  @override
  String get paperRiskSummary => 'ریسک و هزینه برای حساب مجازی';

  @override
  String get paperSpotBuy => 'خرید اسپات';

  @override
  String get paperStop => 'حد ضرر';

  @override
  String get paperTarget => 'هدف سود';

  @override
  String get paperExpectedEntry => 'قیمت برآوردی ورود';

  @override
  String get paperEntryLimit => 'سقف قیمت ورود';

  @override
  String get paperQuantity => 'حجم برنامه';

  @override
  String get paperNotional => 'ارزش برآوردی ورود';

  @override
  String get paperRequiredCash => 'موجودی لازم با کارمزد';

  @override
  String get paperPlannedLoss => 'زیان برنامه‌ریزی‌شده تا حد ضرر';

  @override
  String get paperEstimatedCost => 'هزینهٔ برآوردی ورود و خروج';

  @override
  String get paperPlanExpiry => 'پایان اعتبار مرور';

  @override
  String get paperCandleTime => 'زمان بسته‌شدن کندل مرجع';

  @override
  String get paperPlanQuoteAt => 'زمان دادهٔ برنامه';

  @override
  String get paperMarketChart => 'نمودار کندل‌های یک‌ساعتهٔ فرصت';

  @override
  String get paperScannerBuild => 'بیلد اسکن فرصت';

  @override
  String get paperPlanEngineBuild => 'بیلد ساخت برنامه';

  @override
  String get paperApprovalBuild => 'بیلد تأیید برنامه';

  @override
  String get paperFillAssumptions =>
      'ورود با قیمت بازشدن کندل کامل یک‌دقیقه‌ای بعد از تأیید و حداکثر یک درصد از حجم کندل شبیه‌سازی می‌شود. کارمزد و لغزش اعمال می‌شوند و عبور قیمت از حد ضرر می‌تواند زیان بیشتری ایجاد کند. اگر هر دو حد در یک کندل لمس شوند و ترتیب از قیمت بازشدن مشخص نباشد، شبیه‌ساز خروج با حد ضرر را فرض می‌کند.';

  @override
  String get paperLegacyFillTiming =>
      'در این مدل، بسته‌شدن کندل روی حد ضرر یا پایین‌تر، ورود همان کندل را لغو می‌کند.';

  @override
  String get paperPartialFillProtection =>
      'حفاظت هر بخش خرید از نخستین دقیقهٔ کامل پس از مشاهدهٔ اجرای همان بخش آغاز می‌شود.';

  @override
  String get paperFeeRate => 'کارمزد هر سمت';

  @override
  String get paperSlippageRate => 'لغزش هر سمت';

  @override
  String get paperAmountError => 'مبلغ مثبت با حداکثر ۸ رقم اعشار وارد کنید.';

  @override
  String get paperSaving => 'در حال دریافت پاسخ موتور…';

  @override
  String get paperReviewAgain => 'مرور دوباره';

  @override
  String get paperConfirm => 'تأیید ورود مجازی';

  @override
  String get paperConfirmationUnknown =>
      'پاسخ تأیید دریافت نشد. رسید دوباره از موتور بررسی می‌شود.';

  @override
  String get paperReceipt => 'رسید معاملهٔ مجازی';

  @override
  String get paperViewReceipt => 'مشاهدهٔ رسید';

  @override
  String get paperViewPlan => 'مشاهدهٔ برنامهٔ تأییدشده';

  @override
  String get paperRecentReceipts => 'رسیدهای اخیر';

  @override
  String get paperOpenPositions => 'موقعیت‌های باز';

  @override
  String get paperPositionValue => 'ارزش با قیمت بازار';

  @override
  String get paperCostBasis => 'بهای تمام‌شده با کارمزد';

  @override
  String get paperFilledQuantity => 'حجم اجراشده';

  @override
  String get paperCancelEntry => 'لغو ماندهٔ ورود';

  @override
  String get paperConfirmedAt => 'زمان تأیید';

  @override
  String get paperEntryExpires => 'پایان مهلت ورود';

  @override
  String get paperEntryPending => 'در صف اجرا';

  @override
  String get paperEntryPartial => 'بخشی اجرا شده';

  @override
  String get paperEntryFilled => 'ورود کامل اجرا شد';

  @override
  String get paperEntryCancelled => 'ماندهٔ ورود لغو شد';

  @override
  String get paperEntryExpired => 'مهلت ورود پایان یافت';

  @override
  String get paperEventHistory => 'رویدادهای رسید';

  @override
  String get paperEventAccepted => 'تأیید و رزرو وجه';

  @override
  String get paperEventEntryFill => 'اجرای ورود';

  @override
  String get paperEventStopExit => 'خروج با حد ضرر';

  @override
  String get paperEventTargetExit => 'خروج با هدف سود';

  @override
  String get paperEventProtectionCancel => 'لغو مانده برای خروج محافظتی';

  @override
  String get paperEventFee => 'کارمزد';

  @override
  String get paperExecutionPrice => 'قیمت اجرای مجازی';

  @override
  String get paperExecutionCandle => 'زمان بازشدن کندل اجرا';

  @override
  String get paperEventCash => 'مبلغ رویداد';

  @override
  String get paperRealizedPnl => 'سود و زیان تحقق‌یافته';

  @override
  String get paperJournalTitle => 'ژورنال حساب مجازی';

  @override
  String get paperJournalEmpty => 'هنوز رسیدی در این صفحه ثبت نشده است.';

  @override
  String get paperJournalOlder => 'رسیدهای قدیمی‌تر';

  @override
  String get paperJournalNewest => 'تازه‌ترین رسیدها';

  @override
  String get paperJournalOpenQuantity => 'حجم باز';

  @override
  String get paperJournalFeesPaid => 'کارمزد پرداخت‌شده';

  @override
  String get paperJournalClosedPosition => 'موقعیت بسته‌شده';

  @override
  String get paperJournalNote => 'یادداشت شخصی';

  @override
  String get paperJournalNoteAdd => 'افزودن یادداشت';

  @override
  String get paperJournalNoteEdit => 'ویرایش یادداشت';

  @override
  String get paperJournalNoteSave => 'ذخیرهٔ یادداشت';

  @override
  String get paperJournalNoteSavedAt => 'زمان ذخیرهٔ یادداشت';

  @override
  String get paperJournalNoteConflict =>
      'یادداشت در برگهٔ دیگری تغییر کرده است. برای دیدن نسخهٔ تازه، از ویرایش خارج شوید.';

  @override
  String get paperReplayTitle => 'بازپخش تصمیم';

  @override
  String get paperReplayPrevious => 'گام قبل';

  @override
  String get paperReplayNext => 'گام بعد';

  @override
  String get paperReplayObservation => 'مشاهدهٔ فرصت';

  @override
  String get paperReplayExecution => 'رویداد ثبت‌شده';

  @override
  String get paperReplayObservedAt => 'زمان ثبت مشاهده';

  @override
  String get paperReplayInputs => 'تعداد کندل‌های ورودی ۱ساعته';

  @override
  String get paperReplayInputOpen => 'بازشدن';

  @override
  String get paperReplayInputHigh => 'بیشینه';

  @override
  String get paperReplayInputLow => 'کمینه';

  @override
  String get paperReplayEntryRule => 'شرط ورود ثبت‌شده';

  @override
  String get paperReplaySnapshotHash => 'هش دادهٔ مشاهده';

  @override
  String get paperReplayRuleHash => 'هش نسخهٔ قواعد';

  @override
  String get paperReplayConfirmationPrice => 'قیمت مرجع در تأیید';

  @override
  String get paperReplayConfirmationUnavailable =>
      'کندل بازبینی هنگام ثبت این رسید ذخیره نشده است.';

  @override
  String get paperReplayRevision => 'بازبینی کندل';

  @override
  String get paperRiskControls => 'کنترل ریسک حساب مجازی';

  @override
  String get paperPauseEntries => 'توقف ورود';

  @override
  String get paperResumeEntries => 'ازسرگیری ورود';

  @override
  String get paperEntriesPaused =>
      'ورودهای مجازی متوقف‌اند. حفاظت از موقعیت‌های باز ادامه دارد.';

  @override
  String get paperReconciled =>
      'مانده‌ها، رزروها، موقعیت‌ها و رویدادها با دفتر تطبیق دارند.';

  @override
  String get paperReconcileMismatch =>
      'مغایرت در تطبیق حساب. ورود تازه متوقف است.';

  @override
  String get paperReconcileCash => 'مغایرت موجودی نقدی';

  @override
  String get paperReconcileReservations => 'مغایرت وجه رزروشده';

  @override
  String get paperReconcilePositions => 'مغایرت موقعیت یا بهای تمام‌شده';

  @override
  String get paperReconcileEvents => 'مغایرت جریان وجه یا کارمزد رویدادها';

  @override
  String get paperReconcileChecked => 'زمان تطبیق';

  @override
  String get paperReducePosition => 'کاهش یا بستن موقعیت';

  @override
  String get paperReduceAmount => 'حجم کاهش';

  @override
  String get paperReduceLot => 'گام حجم';

  @override
  String get paperReduceAmountError =>
      'حجم مثبت، در حد موجودی موقعیت و مضرب گام حجم وارد کنید.';

  @override
  String get paperReduceRequest => 'ثبت درخواست کاهش';

  @override
  String get paperReduceDescription =>
      'ماندهٔ ورود لغو می‌شود. کاهش با نخستین کندل کامل پس از درخواست اجرا می‌شود و در نبود داده منتظر می‌ماند.';

  @override
  String get paperReductionPending => 'درخواست کاهش در انتظار اجراست';

  @override
  String get paperReductionFilled => 'کاهش موقعیت اجرا شد';

  @override
  String get paperReductionSuperseded =>
      'خروج محافظتی قبل از اجرای کاهش انجام شد';

  @override
  String get paperEventManualExit => 'خروج با درخواست کاربر';

  @override
  String get paperEventReduceRequest => 'ثبت درخواست کاهش موقعیت';

  @override
  String get paperEventReduceCancelEntry => 'لغو ماندهٔ ورود برای کاهش موقعیت';

  @override
  String get screenMarketSub =>
      'قیمت پایانی آخرین کندل یک‌دقیقه‌ای جفت‌های اسپات USDT';

  @override
  String get marketObservedAt => 'زمان آخرین بررسی بازار';

  @override
  String get marketLoading => 'در حال دریافت دادهٔ دیدبان…';

  @override
  String get marketEmpty =>
      'هیچ جفت اسپات USDT برای دریافت زنده پیکربندی نشده است.';

  @override
  String get marketDisconnected =>
      'ارتباط دیدبان قطع شده است. آخرین دادهٔ تأییدشده نمایش داده می‌شود.';

  @override
  String get marketNoCandle =>
      'هنوز کندل بسته‌شده‌ای از جریان زنده ثبت نشده است.';

  @override
  String get marketClosePrice => 'قیمت پایانی';

  @override
  String get marketClosedAt => 'زمان بسته‌شدن کندل';

  @override
  String get marketAvailableAt => 'زمان در دسترس بودن داده';

  @override
  String get marketScanOpen => 'بررسی این نسخه در دیدبان';

  @override
  String get marketScanTitle => 'بررسی آخرین کندل یک‌ساعته';

  @override
  String get marketScanHelp =>
      'برای نماد انتخابی، همین نسخه باید بک‌تست یک‌ساعته داشته باشد.';

  @override
  String get marketScanSymbol => 'نماد برای بررسی';

  @override
  String get marketScanReady => 'بررسی فرصت';

  @override
  String get marketScanRunning => 'در حال بررسی…';

  @override
  String get marketScanWaitForFeed =>
      'برای بررسی، نمادی با دادهٔ تازه انتخاب کنید.';

  @override
  String get marketScanRecorded => 'فرصت در دیدبان ثبت شد.';

  @override
  String get marketScanNoMatch => 'در آخرین کندل، شرط ورود برقرار نبود.';

  @override
  String get marketScanIncomplete =>
      'تاریخچهٔ کندل‌های کامل برای بررسی این نسخه کافی نیست.';

  @override
  String get marketScanUnexpected => 'نتیجهٔ بررسی از موتور دریافت نشد.';

  @override
  String get marketOpportunityAllSymbols => 'همهٔ نمادها';

  @override
  String get marketOpportunityOnlyCurrent => 'فقط فرصت‌های معتبر';

  @override
  String get marketOpportunityNoFiltered => 'فرصتی مطابق این فیلترها نیست.';

  @override
  String get marketBackgroundTitle => 'اسکن‌های خودکار یک‌ساعته';

  @override
  String get marketBackgroundEnable => 'فعال‌سازی اسکن خودکار';

  @override
  String get marketBackgroundEnabled =>
      'اسکن خودکار این نسخه برای نماد فعال است.';

  @override
  String get marketBackgroundOccupied =>
      'برای این نماد نسخهٔ دیگری فعال است. از فهرست اسکن‌ها آن را مدیریت کنید.';

  @override
  String get marketBackgroundPause => 'توقف اسکن';

  @override
  String get marketBackgroundPausing => 'در حال توقف…';

  @override
  String get marketBackgroundWaiting => 'در انتظار جریان تازهٔ داده';

  @override
  String get marketBackgroundFirst => 'در انتظار نخستین بررسی';

  @override
  String get marketBackgroundLast => 'نتیجهٔ بررسی کندل بسته‌شده در';

  @override
  String get marketOpportunitiesTitle => 'فرصت‌های ثبت‌شده';

  @override
  String get marketOpportunitiesEmpty =>
      'هنوز فرصتی ثبت نشده است. بررسی را از یک نسخهٔ بک‌تست‌شده در کتابخانه آغاز کنید.';

  @override
  String get marketOpportunityCurrent => 'در بازهٔ اعتبار';

  @override
  String get marketOpportunityInactive => 'فعلاً نامعتبر';

  @override
  String get marketOpportunityExpires => 'پایان اعتبار';

  @override
  String get marketOpportunityPrice => 'قیمت مرجع کندل';

  @override
  String get marketOpportunityEntry => 'شرط ورود نسخه برقرار بود';

  @override
  String get marketOpportunityRegimeA => 'شرط ورود شاخهٔ A برقرار بود';

  @override
  String get marketOpportunityRegimeB => 'شرط ورود شاخهٔ B برقرار بود';

  @override
  String get marketOpportunityRule => 'مشاهدهٔ نسخه';

  @override
  String get assistantOpportunityTitle => 'دستیار بررسی فرصت';

  @override
  String get assistantOpportunityProvider =>
      'با درخواست توضیح، دادهٔ عمومی کندل و نوع سیگنال به OpenAI فرستاده می‌شود.';

  @override
  String get assistantOpportunityRequest => 'دریافت توضیح';

  @override
  String get assistantOpportunityLoading => 'در حال دریافت پاسخ دستیار…';

  @override
  String get assistantOpportunityCancel => 'لغو درخواست';

  @override
  String get assistantOpportunityRetry => 'تلاش دوباره';

  @override
  String get assistantOpportunityFailed =>
      'دریافت پاسخ دستیار ممکن نشد. می‌توانید دوباره تلاش کنید.';

  @override
  String get assistantUnavailable => 'دستیار برای این شواهد در دسترس نیست.';

  @override
  String get assistantOpportunityQuota =>
      'سهمیهٔ امروز دستیار تمام شده است و در آغاز روز بعد به وقت UTC تازه می‌شود.';

  @override
  String get assistantOpportunityInProgress =>
      'همین درخواست در حال پردازش است. کمی بعد دوباره بررسی کنید.';

  @override
  String get assistantOpportunityRule =>
      'مرور را از شرط ورود نسخهٔ استراتژی شروع کنید. این شرط منشأ سیگنال ثبت‌شده است.';

  @override
  String get assistantOpportunitySnapshot =>
      'مرور را از کندل مرجع و بازهٔ اعتبار فرصت شروع کنید. این داده مربوط به هنگام ثبت سیگنال است.';

  @override
  String get assistantOpportunityReport =>
      'مرور را از گزارش بک‌تستِ همین نسخه شروع کنید تا نتیجهٔ تاریخی را کنار سیگنال ثبت‌شده ببینید.';

  @override
  String get assistantOpportunityOpenSnapshot => 'مشاهدهٔ دادهٔ ثبت‌شده';

  @override
  String get assistantPaperProposal => 'پیشنهاد پیش‌نمایش Paper';

  @override
  String get assistantPaperSignalRange =>
      'حد ضرر از کف و هدف از سقف کندل ثبت‌شدهٔ سیگنال گرفته شده است.';

  @override
  String get assistantPaperCostInPreview =>
      'هزینه، حجم و ریسک پس از بررسی حساب و قیمت تازه در پیش‌نمایش دیده می‌شوند.';

  @override
  String get assistantPaperPreview => 'ساخت پیش‌نمایش Paper';

  @override
  String get assistantPaperPreviewLoading => 'در حال بررسی قیمت و ریسک…';

  @override
  String get assistantPaperPreviewInactive =>
      'ساخت پیش‌نمایش به فرصت معتبر و اتصال موتور نیاز دارد.';

  @override
  String get assistantPaperAccountNeeded =>
      'برای این پیش‌نمایش ابتدا حساب Paper را ایجاد کنید.';

  @override
  String get assistantPaperPreviewFailed => 'پیش‌نمایش Paper آماده نشد.';

  @override
  String get assistantOpportunityCached => 'توضیح ذخیره‌شده';

  @override
  String get assistantResearchTitle => 'دستیار مرور گزارش';

  @override
  String get assistantResearchCompareTitle => 'دستیار مقایسهٔ گزارش‌ها';

  @override
  String get assistantResearchProvider =>
      'برای مرور با مدل، فقط معیارهای بازده، افت سرمایه و تعداد معاملات بستهٔ خارج از نمونه به OpenAI فرستاده می‌شوند.';

  @override
  String get assistantResearchAssumptions =>
      'موتور اختلاف‌هایی در فرض‌های اجرا پیدا کرد. مرور را از همین اختلاف‌ها شروع کنید.';

  @override
  String get assistantResearchReturn =>
      'مرور را از بازده خالص خارج از نمونه شروع کنید. این معیار به دورهٔ ثبت‌شده در گزارش محدود است.';

  @override
  String get assistantResearchDrawdown =>
      'مرور را از بیشترین افت سرمایه خارج از نمونه شروع کنید. این افت فاصلهٔ یک قله تا کف بعدی را نشان می‌دهد.';

  @override
  String get assistantResearchSample =>
      'مرور را از تعداد معاملات بستهٔ خارج از نمونه شروع کنید. نمونهٔ کوچک دامنهٔ نتیجه‌گیری را محدود می‌کند.';

  @override
  String assistantResearchThin(int minimum) {
    return 'رسیدن دست‌کم به $minimum معاملهٔ بسته برای همهٔ گزارش‌ها احراز نشده است. نتیجه را با توجه به محدودیت نمونه بخوانید.';
  }

  @override
  String get assistantResearchSources => 'مشاهدهٔ منابع گزارش';

  @override
  String get assistantResearchOos => 'دورهٔ خارج از نمونه';

  @override
  String get assistantResearchMissingMetric =>
      'این معیار برای این گزارش در دسترس نیست.';

  @override
  String get assistantDraftTitle => 'پیش‌نویس از متن';

  @override
  String get assistantDraftDescription => 'توضیح استراتژی';

  @override
  String get assistantDraftExample =>
      'مثال: روی کندل ۱ ساعته، بالای میانگین ۲۰ کندلی وارد شو و زیر میانگین ۱۰ کندلی خارج شو. سهم سرمایه ۲۵٪.';

  @override
  String get assistantDraftDisclosure =>
      'متنی که اینجا وارد می‌کنید برای ساخت پیش‌نویس به OpenAI ارسال می‌شود.';

  @override
  String get assistantDraftSubmit => 'ساخت پیش‌نویس';

  @override
  String get assistantDraftReady => 'پیش‌نویس آمادهٔ بازبینی است';

  @override
  String get assistantDraftNeedsDefinition =>
      'برای تهیهٔ پیش‌نویس، این موارد را در متن مشخص کنید';

  @override
  String get assistantDraftAskEntry =>
      'در بسته‌شدن کندل کدام شرط باعث ورود می‌شود؟';

  @override
  String get assistantDraftAskExit =>
      'کدام شرط روی کندل بسته‌شده باعث خروج می‌شود؟';

  @override
  String get assistantDraftAskExposure =>
      'چه درصدی از سرمایه به موقعیت اختصاص یابد؟ درصد را با رقم بنویسید.';

  @override
  String get assistantDraftAskTimeframe =>
      'بازهٔ پایهٔ کندل کدام است؟ ۱ یا ۱۵ دقیقه، ۱ یا ۴ ساعت، یا ۱ روز.';

  @override
  String get assistantDraftAskSupported =>
      'شرط را با قواعد ورود و خروج اسپات و دادهٔ کندل بسته‌شده تعریف کنید.';

  @override
  String get assistantDraftAskParameters =>
      'نام اندیکاتور، دوره و آستانه‌های لازم را مشخص کنید و عددها را با رقم بنویسید.';

  @override
  String assistantDraftEntry(String rule) {
    return 'ورود وقتی $rule باشد.';
  }

  @override
  String assistantDraftExit(String rule) {
    return 'خروج وقتی $rule باشد.';
  }

  @override
  String get assistantDraftExposure => 'سهم سرمایه';

  @override
  String assistantDraftData(String timeframe, int bars) {
    return 'بازهٔ پایه $timeframe، با حداقل $bars کندل بسته برای بررسی قواعد';
  }

  @override
  String get assistantDraftOpenEditor => 'بازبینی در ویرایشگر قواعد';

  @override
  String assistantOpportunityTokens(int input, int output) {
    return '$input توکن ورودی، $output توکن خروجی';
  }

  @override
  String get marketOpportunityReport => 'مشاهدهٔ بک‌تست';

  @override
  String get navGroupReview => 'بررسی';

  @override
  String get navGroupControl => 'کنترل';

  @override
  String get navSettings => 'تنظیمات';

  @override
  String get openMenu => 'باز کردن منو';

  @override
  String get statusModeResearch => 'پژوهش · بدون سفارش واقعی';

  @override
  String get statusModePaper => 'معاملهٔ مجازی';

  @override
  String get statusModeLive => 'معاملهٔ واقعی';

  @override
  String get statusModeUnknown => 'حالت اجرا نامشخص';

  @override
  String get statusAccounting => 'ارز مبنا';

  @override
  String get statusLive => 'داده زنده';

  @override
  String get statusLiveOff => 'خاموش';

  @override
  String get statusLiveFresh => 'تازه';

  @override
  String get statusLiveStale => 'کهنه';

  @override
  String get statusLiveReconnecting => 'در حال اتصال دوباره';

  @override
  String get statusLiveUnknown => 'نامشخص';

  @override
  String get statusLiveUnavailable => 'در دسترس نیست';

  @override
  String statusBarAge(String state, int seconds) {
    return '$state · $seconds ثانیه از آخرین شمع';
  }

  @override
  String get statusEngine => 'موتور Go';

  @override
  String get statusEngineRunning => 'فعال';

  @override
  String get statusEnginePaused => 'متوقف';

  @override
  String get statusEngineDown => 'قطع';

  @override
  String get statusEngineUnknown => 'نامشخص';

  @override
  String statusWorkers(int count) {
    return '$count کارگر';
  }

  @override
  String get statusFx => 'نرخ تبدیل نمایشی';

  @override
  String get statusFxNone => 'هنوز نرخی ثبت نشده';

  @override
  String get statusFxManual => 'دستی';

  @override
  String get engineUnreachable =>
      'موتور در دسترس نیست. در حال تلاش برای اتصال دوباره…';

  @override
  String engineLastSeen(String time) {
    return 'موتور در دسترس نیست. آخرین وضعیت در $time دریافت شد. در حال تلاش برای اتصال دوباره…';
  }

  @override
  String get screenHomeSub =>
      'وضعیت موتور، آخرین چرخه یادگیری و آزمایش‌های اخیر';

  @override
  String get screenLibrarySub => 'الگوریتم‌ها، نسخه‌ها و دستورالعمل‌ها';

  @override
  String get screenBuilderSub =>
      'فرضیه، داده، الگوریتم، هزینه‌ها و برنامه اعتبارسنجی در شش گام';

  @override
  String get screenQueueSub => 'پیشرفت اجراها، بودجه و همه تلاش‌ها';

  @override
  String get screenReportsSub => 'نتیجه هر اجرا به زبان ساده، با همه فرض‌ها';

  @override
  String get screenCompareSub => 'اول تفاوت فرض‌ها، بعد معیارها';

  @override
  String get screenPnlSub =>
      'محاسبه دوباره سود و زیان با سرمایه، اندازه و هزینه‌های دیگر';

  @override
  String get screenLearningSub => 'قهرمان، چالشگر و دروازه ارتقا';

  @override
  String get screenChartSub => 'شمع‌ها، شاخص‌های موتور و نشانگر تصمیم‌ها';

  @override
  String get screenDataSub => 'مجموعه‌داده‌ها، پوشش، مشکلات کیفیت و داده زنده';

  @override
  String get screenSettingsSub => 'نرخ تبدیل نمایشی و تنظیمات موتور';

  @override
  String get chartCrosshair => 'زیر اشاره‌گر';

  @override
  String get chartCrosshairNone => 'اشاره‌گر روی نمودار نیست';

  @override
  String get retry => 'تلاش دوباره';

  @override
  String loadFailed(String error) {
    return 'بارگیری ناموفق بود: $error';
  }

  @override
  String get pagePrev => 'قبلی';

  @override
  String get pageNext => 'بعدی';

  @override
  String pageOf(int from, int to, int total) {
    return '$from–$to از $total';
  }

  @override
  String get dataSubtitle =>
      'مجموعه‌های نسخه‌بندی‌شده، کیفیت، پوشش زمانی و دریافت زنده. اصلاح منبع همیشه نسخه تازه می‌سازد.';

  @override
  String get dataLiveStream => 'جریان زنده';

  @override
  String dataLiveStreamValue(int count, String source) {
    return '$count جفت · $source';
  }

  @override
  String get dataLiveOff => 'خاموش';

  @override
  String get dataLastBarAge => 'سن آخرین کندل';

  @override
  String dataSeconds(int n) {
    return '$n ثانیه';
  }

  @override
  String get dataOutagesToday => 'قطعی‌های امروز';

  @override
  String dataOutagesValue(int count, int minutes) {
    return '$count · مجموع $minutes دقیقه';
  }

  @override
  String get dataStorage => 'فضای ذخیره';

  @override
  String get dataDatasets => 'مجموعه‌های داده';

  @override
  String get dataColVersion => 'نسخه';

  @override
  String get dataColPair => 'جفت';

  @override
  String get dataColTimeframe => 'تایم‌فریم';

  @override
  String get dataColRange => 'بازه';

  @override
  String get dataColQuality => 'کیفیت';

  @override
  String get dataColExperiments => 'آزمایش‌های وابسته';

  @override
  String get dataQualityOk => 'سالم';

  @override
  String dataQualityGaps(int n) {
    return '$n شکاف';
  }

  @override
  String dataQualityFilled(int n) {
    return '$n پرشده';
  }

  @override
  String get dataDatasetsEmpty =>
      'هنوز نسخه‌ای از داده ساخته نشده است. از فرم واردسازی، اولین بازه را وارد کنید.';

  @override
  String get dataCoverage => 'پوشش زمانی';

  @override
  String get dataCoverageLegend => 'نوار نارنجی = شکاف یا داده نامعتبر';

  @override
  String get dataCoverageEmpty => 'هنوز کندلی ذخیره نشده است.';

  @override
  String get dataIssues => 'مشکلات کیفیت';

  @override
  String get dataIssuesEmpty => 'مشکلی ثبت نشده است.';

  @override
  String get issueGap => 'شکاف';

  @override
  String get issueOutOfOrder => 'ترتیب نادرست';

  @override
  String get issueDuplicate => 'تکراری';

  @override
  String get issueBadPrice => 'قیمت نامعتبر';

  @override
  String get issueZeroVolume => 'حجم صفر';

  @override
  String get issueCorrection => 'اصلاح منبع';

  @override
  String get issueOutage => 'قطعی';

  @override
  String get strategySpotLong =>
      'این استراتژی فقط معاملات Long اسپات را پشتیبانی می‌کند.';

  @override
  String get perpRiskSize => 'محاسبهٔ اندازهٔ موقعیت از بودجهٔ زیان';

  @override
  String get perpRiskHelp =>
      'حد ضرر بر پایهٔ Mark فعال می‌شود. زیان تا قیمت فرضی خروج بر پایهٔ Last و با احتساب کارمزد برآورد می‌شود. بودجهٔ زیان، Funding و فاصلهٔ قیمت تا خروج هنگام شکاف را پوشش نمی‌دهد. بازپخش Funding تاریخی و قیمت خروج در کندل را در نتیجه لحاظ می‌کند.';

  @override
  String get perpRiskBudget => 'بودجهٔ زیان · USDT';

  @override
  String get perpRiskFill => 'قیمت فرضی خروج بر پایهٔ Last · USDT';

  @override
  String get perpRiskBuffer => 'فاصلهٔ ایمنی پس از حد ضرر · bps';

  @override
  String get perpRiskModeledLoss => 'زیان برآوردی با کارمزد';

  @override
  String get perpRiskBufferMark => 'آستانهٔ Mark با فاصلهٔ ایمنی';

  @override
  String get perpReplayTitle => 'بازپخش موقعیت مشتقه';

  @override
  String get perpReplayEstimate =>
      'این بازپخش، نتیجهٔ تقریبی یک موقعیت ایزوله را بر پایهٔ کندل‌های یک‌دقیقه‌ای نشان می‌دهد. اگر در یک کندل هم Mark به آستانهٔ لیکوئیدیشن برسد و هم حد ضرر لمس شود، مدل خروج را با لیکوئیدیشن ثبت می‌کند. قیمت اجرای سفارش در بازار ممکن است متفاوت باشد.';

  @override
  String get perpReplayFrom => 'زمان ورود · UTC';

  @override
  String get perpReplayUntil => 'پایان بازه · UTC';

  @override
  String get perpReplayQuantity => 'اندازهٔ موقعیت · BTC';

  @override
  String get perpReplayAccount => 'موجودی حساب · USDT';

  @override
  String get perpReplayLeverage => 'اهرم';

  @override
  String get perpReplayFee => 'کارمزد هر سمت · bps';

  @override
  String get perpReplayStop => 'حد ضرر · USDT';

  @override
  String get perpReplayBasis => 'مبنای فعال شدن حد ضرر';

  @override
  String get perpReplayReduceAt => 'زمان خروج جزئی (اختیاری) · UTC';

  @override
  String get perpReplayReduceQty => 'مقدار خروج · BTC';

  @override
  String get perpReplayInputHint =>
      'زمان شروع و پایان باید در بازهٔ آرشیو باشند. برای ثبت خروج جزئی، زمان و مقدار را وارد کنید. مقدار خروج باید از اندازهٔ موقعیت کمتر باشد.';

  @override
  String get perpReplayRun => 'اجرای بازپخش';

  @override
  String get perpReplayRunning => 'بازپخش در حال اجراست';

  @override
  String get perpReplayEntry => 'ورود';

  @override
  String get perpReplayReduction => 'خروج جزئی';

  @override
  String get perpReplayStopped => 'خروج با حد ضرر';

  @override
  String get perpReplayLiquidation => 'لیکوئیدیشن مدل‌شده';

  @override
  String get perpReplayHorizon => 'خروج در پایان بازه';

  @override
  String get perpReplayNotional => 'ارزش اسمی ورود';

  @override
  String get perpReplayInitialMargin => 'مارجین اولیه';

  @override
  String get perpReplayBalance => 'موجودی پایانی';

  @override
  String get perpReplayGross => 'سود و زیان حرکت قیمت';

  @override
  String get perpReplayFees => 'کارمزد';

  @override
  String get perpReplayNetFunding => 'Funding خالص';

  @override
  String get perpReplayDeficit => 'کسری پس از مصرف وثیقهٔ ایزوله';

  @override
  String get perpReplayBothTouched =>
      'در یک کندل یک‌دقیقه‌ای، Mark به آستانهٔ لیکوئیدیشن رسید و حد ضرر هم فعال شد. در این برآورد، موقعیت با قاعدهٔ لیکوئیدیشن بسته شد.';

  @override
  String get perpReplayEvent => 'رویداد';

  @override
  String get perpReplayEventPrice => 'قیمت ثبت‌شده (Last یا Mark) · USDT';

  @override
  String get perpReplayMore => 'نمایش رویدادهای بعدی';

  @override
  String get perpArchiveTitle => 'آرشیو داده‌های قرارداد دائمی';

  @override
  String get perpArchiveMonth => 'ماه آرشیو · UTC';

  @override
  String get perpArchiveMonthError => 'ماه کامل را با قالب YYYY-MM وارد کنید.';

  @override
  String get perpArchiveImport => 'وارد کردن آرشیو';

  @override
  String get perpArchiveImporting => 'آرشیو در حال دریافت و بررسی است…';

  @override
  String get perpArchiveEmpty => 'برای این ماه آرشیوی ثبت نشده است.';

  @override
  String get perpArchiveLoading => 'اطلاعات پوشش ماه در حال بارگیری است…';

  @override
  String get perpArchiveMinutes => 'کندل یک‌دقیقه‌ای برای هر سری';

  @override
  String get perpArchiveFundingRates => 'تعداد نرخ‌های Funding';

  @override
  String get perpFundingVerify => 'تأیید داده‌های تسویهٔ Funding';

  @override
  String get perpFundingVerifying => 'تسویه‌های Funding در حال بررسی‌اند…';

  @override
  String get perpFundingVerifiedCount => 'تسویه‌های Funding تأییدشده';

  @override
  String get perpArchiveDailyCloses => 'قیمت پایانی روزانه · USDT · UTC';

  @override
  String get perpArchiveLast => 'Last';

  @override
  String get perpArchiveMark => 'Mark';

  @override
  String get perpMarginSchedule => 'طبقات مارجین تاریخی';

  @override
  String get perpMarginNotionalCap => 'حد بالای ارزش اسمی';

  @override
  String get perpMarginMaxLeverage => 'سقف اهرم اولیه';

  @override
  String get perpMarginMaintenanceRate => 'نرخ مارجین نگهداری';

  @override
  String get perpMarginMaintenanceAtCap => 'مارجین نگهداری در سقف طبقه';

  @override
  String get dataImport => 'واردسازی تاریخچه';

  @override
  String get dataSource => 'منبع';

  @override
  String get dataSourceArchive => 'Binance public archive (klines)';

  @override
  String get dataPairs => 'جفت‌ها';

  @override
  String get dataFrom => 'از';

  @override
  String get dataTo => 'تا';

  @override
  String get dataDateHelp => 'تاریخ میلادی، UTC، به شکل 2024-01-31';

  @override
  String get dataTimeframe => 'تایم‌فریم نسخه';

  @override
  String get dataGapPolicy => 'سیاست شکاف';

  @override
  String get gapFlag => 'علامت‌گذاری، بدون پرکردن';

  @override
  String get gapStop => 'توقف آزمایش';

  @override
  String get gapFfill => 'پرکردن با آخرین قیمت معلوم (بدون داده آینده)';

  @override
  String get dataImportButton => 'واردسازی و ساخت نسخه';

  @override
  String get dataImportNote =>
      'واردسازی مجدد همان بازه رکورد تکراری نمی‌سازد. هر نسخه شناسه محتوا دارد و آزمایش‌های قبلی تغییر نمی‌کنند.';

  @override
  String get dataImportRunning => 'در حال واردسازی…';

  @override
  String dataImportProgress(String symbol, int done, int total, int inserted) {
    return '$symbol: $done از $total فایل · $inserted کندل تازه';
  }

  @override
  String get dataImportDone => 'نسخه ساخته شد';

  @override
  String get dataImportFailed => 'واردسازی ناموفق بود';

  @override
  String get errPickPair => 'دست‌کم یک جفت انتخاب کنید.';

  @override
  String get errDate => 'تاریخ را به شکل 2024-01-31 وارد کنید.';

  @override
  String get errRange => '«از» باید پیش از «تا» باشد و «تا» از امروز نگذرد.';

  @override
  String get settingsCurrency => 'ارز مبنا و تبدیل به تومان';

  @override
  String get settingsAccounting => 'ارز مبنای محاسبات';

  @override
  String get settingsAccountingNote => 'ثابت؛ همه سود و زیان، ریسک و مقایسه‌ها';

  @override
  String get settingsDisplayRate => 'نرخ نمایشی';

  @override
  String get settingsDisplayRateNote =>
      'فقط در نمایش و خروجی؛ وارد محاسبه نمی‌شود';

  @override
  String get settingsRateField => 'نرخ امروز (تومان به ازای ۱ USDT)';

  @override
  String get settingsRateHelp => 'عدد مثبت، حداکثر دو رقم اعشار';

  @override
  String get settingsDateField => 'تاریخ اعمال';

  @override
  String get settingsSourceField => 'منبع / یادداشت';

  @override
  String get settingsSourceHelp => 'اختیاری؛ خالی یعنی «دستی»';

  @override
  String get settingsSaveRate => 'ثبت نرخ';

  @override
  String get settingsRateSaved => 'نرخ ثبت شد';

  @override
  String get settingsRateNote =>
      'واحد نمایش «تومان» است (۱ تومان = ۱۰ ریال). هر گزارش نرخی را که با آن تبدیل شده نگه می‌دارد؛ ثبت نرخ تازه، گزارش‌های قبلی را تغییر نمی‌دهد.';

  @override
  String get settingsHistory => 'تاریخچه نرخ‌ها';

  @override
  String get settingsColDate => 'تاریخ';

  @override
  String get settingsColRate => 'نرخ';

  @override
  String get settingsColSource => 'منبع';

  @override
  String get settingsColEntered => 'ثبت';

  @override
  String get settingsColReports => 'گزارش‌های وابسته';

  @override
  String get settingsHistoryEmpty =>
      'هنوز نرخی ثبت نشده است. نرخ امروز را در فرم بالا وارد کنید.';

  @override
  String get settingsOther => 'منابع موتور، پیش‌فرض‌های یادگیری و نگهداری';

  @override
  String get settingsOtherNote =>
      'این بخش‌ها همراه صف اجرا (M4) و چرخه یادگیری (M5) فعال می‌شوند.';

  @override
  String get errRate => 'نرخ باید عددی مثبت با حداکثر دو رقم اعشار باشد.';

  @override
  String get errFutureDate => 'تاریخ نمی‌تواند در آینده باشد.';

  @override
  String get invalid => 'نامعتبر';

  @override
  String get unitUsdt => 'USDT';

  @override
  String durationDays(int d) {
    return '$d روز';
  }

  @override
  String durationHours(int h) {
    return '$h ساعت';
  }

  @override
  String durationMinutes(int m) {
    return '$m دقیقه';
  }

  @override
  String get reportsNew => 'اجرای تازه';

  @override
  String get reportsEmpty =>
      'هنوز گزارشی ساخته نشده است. با «اجرای تازه» اولین آزمون را بسازید.';

  @override
  String reportsCompareSelected(int n) {
    return 'مقایسه $n گزارش';
  }

  @override
  String get reportsColTitle => 'گزارش';

  @override
  String get reportsColCreated => 'ساخته‌شده';

  @override
  String get reportsColNet => 'سود خالص (OOS)';

  @override
  String get reportsColReturn => 'بازده';

  @override
  String get reportsColTrades => 'معاملات';

  @override
  String get reportsColVerdict => 'نتیجه';

  @override
  String get reportsColHoldout => 'آزمون نهایی';

  @override
  String get reportsSelect => 'انتخاب برای مقایسه';

  @override
  String get newDatasets => 'نسخه‌های داده';

  @override
  String get newDatasetsHelp => 'یک نسخه برای هر جفت؛ همه با یک تایم‌فریم';

  @override
  String get newDatasetsEmpty =>
      'نسخه‌ای نیست. ابتدا در صفحه داده یک بازه وارد کنید.';

  @override
  String get newStrategy => 'راهبرد';

  @override
  String get newParams => 'پارامترها';

  @override
  String get newCapital => 'سرمایه اولیه';

  @override
  String get newFeeBps => 'کارمزد هر سمت';

  @override
  String get newSlipBps => 'لغزش هر سمت';

  @override
  String get bps => 'bps';

  @override
  String get bpsHelp => '۱ bps = ۰٫۰۱٪؛ مثلاً ۱۰ یعنی ۰٫۱٪';

  @override
  String get newFolds => 'تعداد گام‌های آزمون';

  @override
  String get newHoldout => 'سهم آزمون نهایی';

  @override
  String get newHoldoutHelp => 'درصد پایانی داده که پنهان می‌ماند';

  @override
  String get newRolling => 'پنجره آموزش غلتان';

  @override
  String get newRun => 'اجرا و ساخت گزارش';

  @override
  String get newRunning => 'در حال ارزیابی گام‌به‌گام…';

  @override
  String get errRequired => 'این مقدار لازم است.';

  @override
  String get errPositive => 'عددی مثبت وارد کنید.';

  @override
  String get errNumber => 'عدد معتبر وارد کنید.';

  @override
  String get errBps => 'عددی بین ۰ و ۱۰۰۰ با حداکثر دو رقم اعشار.';

  @override
  String get errPickDataset => 'دست‌کم یک نسخه داده انتخاب کنید.';

  @override
  String get reportTitle => 'گزارش';

  @override
  String get reportExportCsv => 'خروجی CSV';

  @override
  String get reportExportMetrics => 'معیارها CSV';

  @override
  String get reportExportJson => 'تعریف JSON';

  @override
  String get reportReproduce => 'اجرای مجدد (بازتولید)';

  @override
  String get reportReproduceOk => 'بازتولید شد: همه اعداد دقیقاً یکسان‌اند.';

  @override
  String get reportReproduceFail => 'بازتولید متفاوت بود؛ گزارش را بررسی کنید.';

  @override
  String get reportAddCompare => 'افزودن به مقایسه';

  @override
  String get reportInCompare => 'در فهرست مقایسه';

  @override
  String get reportOpenPnl => 'آزمودن سرمایه و کارمزد دیگر در ماشین‌حساب';

  @override
  String get reportSummary => 'خلاصه به زبان ساده';

  @override
  String get reportWaterfall => 'از سود ناخالص تا سود خالص';

  @override
  String get reportFinalEquity => 'ارزش نهایی حساب';

  @override
  String get reportToman => 'معادل تومانی';

  @override
  String reportTomanRate(String id, String date) {
    return 'نرخ #$id · $date';
  }

  @override
  String get reportTomanNone => 'نرخی ثبت نشده';

  @override
  String get reportBreakEven => 'کارمزد سر‌به‌سر';

  @override
  String get reportBreakEvenNone => 'هیچ کارمزدی آن را سودده نمی‌کند';

  @override
  String get reportEquity => 'منحنی ارزش حساب';

  @override
  String get reportCandidate => 'این راهبرد';

  @override
  String get benchBuyAndHold => 'خرید و نگهداری';

  @override
  String get benchHoldCash => 'نگهداری نقد';

  @override
  String get regionInSample => 'داده آموزش';

  @override
  String get regionOos => 'خارج از نمونه';

  @override
  String get regionHoldout => 'آزمون نهایی';

  @override
  String get reportFolds => 'گام‌های ارزیابی گام‌به‌گام';

  @override
  String get foldStep => 'گام';

  @override
  String get foldTrainUntil => 'آموزش تا';

  @override
  String get foldTest => 'آزمون';

  @override
  String get foldReturn => 'بازده خالص';

  @override
  String get foldDrawdown => 'افت';

  @override
  String get foldTrades => 'معاملات';

  @override
  String get reportStress => 'سناریوهای تنش';

  @override
  String get stress_fee_x2 => 'کارمزد × ۲';

  @override
  String get stress_slippage_x3 => 'لغزش × ۳';

  @override
  String get stress_latency_plus_1 => 'تأخیر +۱ کندل';

  @override
  String get reportSensitivity => 'حساسیت پارامتر';

  @override
  String reportSensitivityHelp(String x, String y) {
    return 'بازده خالص خارج از نمونه · افقی $x$y';
  }

  @override
  String reportSensitivityY(String y) {
    return '، عمودی $y';
  }

  @override
  String get reportSensitivityNone =>
      'این راهبرد پارامتر سیگنالی برای آزمون همسایگی ندارد.';

  @override
  String get reportHoldout => 'آزمون نهایی (holdout)';

  @override
  String get reportHoldoutHidden =>
      'نتیجه آزمون نهایی پنهان است تا تصمیم‌ها روی آن تنظیم نشوند. هر بار دیدن ثبت می‌شود.';

  @override
  String get reportHoldoutShow => 'نمایش آزمون نهایی';

  @override
  String get reportHoldoutConfirm =>
      'نمایش آزمون نهایی ثبت می‌شود و در گزارش به‌عنوان «دیده‌شده» نشان داده خواهد شد. پس از دیدن، تنظیم دوباره پارامترها روی این داده نتیجه را بی‌اعتبار می‌کند. ادامه می‌دهید؟';

  @override
  String reportHoldoutViews(int n) {
    return 'آزمون نهایی: $n بار مشاهده';
  }

  @override
  String get reportTrades => 'معاملات خارج از نمونه';

  @override
  String get tradeEntryExit => 'ورود → خروج';

  @override
  String get tradeGross => 'ناخالص';

  @override
  String get tradeCost => 'هزینه';

  @override
  String get tradeNet => 'خالص';

  @override
  String get tradeOpen => 'باز';

  @override
  String get cancel => 'انصراف';

  @override
  String get confirm => 'تأیید';

  @override
  String badgeEngine(String v) {
    return 'کد $v';
  }

  @override
  String badgeDatasets(String ids) {
    return 'داده $ids';
  }

  @override
  String get compareSubtitle =>
      'نتایج فقط وقتی کنار هم معنا دارند که فرض‌ها یکسان باشند؛ تفاوت‌ها پیش از معیارها نمایش داده می‌شوند.';

  @override
  String get compareAssumptions => 'هم‌ارزی فرض‌ها';

  @override
  String get compareAssumption => 'فرض';

  @override
  String get compareSame => 'یکسان';

  @override
  String get compareDiffers => 'متفاوت';

  @override
  String get compareNote => 'در تفسیر لحاظ شود';

  @override
  String compareMismatch(int n, String what) {
    return '$n تفاوت در فرض‌ها: $what';
  }

  @override
  String get compareEquity => 'منحنی ارزش خارج از نمونه (USDT)';

  @override
  String get compareEquityHelp => 'هر اجرا رنگ و سبک خط جداگانه دارد.';

  @override
  String get compareMetrics => 'معیارها';

  @override
  String get compareMetric => 'معیار';

  @override
  String get compareTotalCost => 'هزینه کل';

  @override
  String get compareEligible => 'واجد شرایط';

  @override
  String get compareYes => 'بله';

  @override
  String get compareNo => 'خیر';

  @override
  String get compareConclusion => 'جمع‌بندی';

  @override
  String get compareEmpty =>
      'دست‌کم دو گزارش را از فهرست گزارش‌ها برای مقایسه انتخاب کنید.';

  @override
  String get compareClear => 'پاک کردن فهرست';

  @override
  String get pnlSubtitle =>
      'سود و زیان اجرای ثبت‌شده یا سناریوی یک معامله را بررسی کنید.';

  @override
  String get pnlTabRun => 'اجرای ثبت‌شده';

  @override
  String get pnlTabTrade => 'یک معاملهٔ اسپات';

  @override
  String get pnlTabPerp => 'قرارداد دائمی';

  @override
  String get pnlPerpNote =>
      'این بخش سناریوی فرضی قرارداد خطی USDT با مارجین ایزوله را محاسبه می‌کند. قیمت ورود و خروج را با احتساب لغزش وارد کنید.';

  @override
  String get pnlPerpCheckMark => 'ارزیابی مارجین با Mark';

  @override
  String get pnlPerpMarkScope =>
      'آستانه با جدول مارجین تاریخی BTCUSDT برای ژانویهٔ ۲۰۲۴ برآورد می‌شود.';

  @override
  String get pnlPerpOpenedOn => 'تاریخ ورود · UTC';

  @override
  String get pnlPerpOpenedOnError => 'تاریخ را به شکل YYYY-MM-DD وارد کنید.';

  @override
  String get pnlPerpMark => 'قیمت Mark · USDT';

  @override
  String get pnlPerpIsolatedFunding =>
      'مقدار Funding اعمال‌شده به وثیقهٔ ایزوله · USDT';

  @override
  String get pnlPerpMarkResult => 'ارزیابی مارجین در Mark';

  @override
  String get pnlPerpMarkUnavailable =>
      'ارزیابی مارجین با این ورودی‌ها در دسترس نیست.';

  @override
  String get pnlPerpMarkInputs =>
      'تاریخ ورود، قیمت Mark و Funding اعمال‌شده را بررسی کنید.';

  @override
  String get pnlPerpMarkTriggered =>
      'در Mark واردشده، ارزش خالص موقعیت به مارجین نگهداری رسیده یا از آن کمتر است.';

  @override
  String get pnlPerpMarkWithinMargin =>
      'ارزش خالص موقعیت در Mark از مارجین نگهداری بیشتر است.';

  @override
  String get pnlPerpTriggerMark => 'قیمت Mark در آستانهٔ لیکوئیدیشن';

  @override
  String get pnlPerpNoTriggerMark =>
      'آستانه‌ای در محدودهٔ قیمت پشتیبانی‌شده پیدا نشد.';

  @override
  String get pnlPerpMarkCollateral => 'وثیقهٔ ایزوله پس از اعمال Funding';

  @override
  String get pnlPerpMarkEquity => 'ارزش خالص موقعیت در Mark';

  @override
  String get perpMarginMaintenanceAtMark => 'مارجین نگهداری در Mark';

  @override
  String get pnlPerpFreeAfterOpen => 'موجودی آزاد پس از بازکردن موقعیت';

  @override
  String get pnlPerpLong => 'خرید (Long)';

  @override
  String get pnlPerpShort => 'فروش (Short)';

  @override
  String get pnlPerpQty => 'مقدار BTC';

  @override
  String get pnlPerpAccount => 'موجودی حساب پیش از ورود · USDT';

  @override
  String get pnlPerpLeverage => 'اهرم';

  @override
  String get pnlPerpLeverageError =>
      'اهرم را به‌شکل عدد صحیح و بزرگ‌تر از صفر وارد کنید.';

  @override
  String get pnlPerpFunding => 'خالص Funding';

  @override
  String get pnlPerpFundingError =>
      'مبلغ Funding را با حداکثر ۸ رقم اعشار وارد کنید.';

  @override
  String get pnlPerpFundingHelp =>
      'مقدار دریافتی را مثبت و مقدار پرداختی را منفی وارد کنید.';

  @override
  String get pnlPerpNotional => 'ارزش اسمی موقعیت';

  @override
  String get pnlPerpMargin => 'مارجین اولیه';

  @override
  String get pnlPerpFees => 'مجموع کارمزد ورود و خروج';

  @override
  String get pnlPerpMarginRoi => 'بازده نسبت به مارجین اولیه';

  @override
  String get pnlPerpAccountReturn => 'بازده نسبت به موجودی حساب';

  @override
  String get pnlInputs => 'ورودی‌ها';

  @override
  String get pnlReport => 'اجرای ثبت‌شده';

  @override
  String get pnlNoReports => 'هنوز گزارشی نیست؛ ابتدا یک اجرای تازه بسازید.';

  @override
  String get pnlSize => 'اندازه موقعیت نسبت به اجرای اصلی';

  @override
  String get pnlSizeHelp => '۱۰۰٪ یعنی همان اندازه ثبت‌شده';

  @override
  String get pnlRate => 'نرخ تبدیل نمایشی';

  @override
  String get pnlRateNone => 'بدون تومان';

  @override
  String get pnlReset => 'بازگشت به تنظیمات اجرای اصلی';

  @override
  String get pnlOriginalNet => 'سود خالص اجرای اصلی';

  @override
  String get pnlNet => 'سود خالص';

  @override
  String get pnlFinal => 'ارزش نهایی';

  @override
  String get pnlBreakEvenFee => 'کارمزد سر‌به‌سر';

  @override
  String get pnlEquity => 'ارزش حساب';

  @override
  String get pnlTradeInputs => 'ورودی‌های معامله';

  @override
  String get pnlSpotNote =>
      'بازار اسپات: خرید و سپس فروش. فروش استقراضی ممکن نیست.';

  @override
  String get pnlEntry => 'قیمت ورود';

  @override
  String get pnlExit => 'قیمت خروج';

  @override
  String get pnlAmount => 'مبلغ خرید';

  @override
  String get pnlQty => 'مقدار';

  @override
  String get pnlCost => 'هزینه کل خرید';

  @override
  String get pnlReturn => 'بازده روی هزینه';

  @override
  String get pnlBreakEvenExit => 'قیمت فروش سر‌به‌سر';

  @override
  String get pnlTomanNet => 'سود خالص به تومان';

  @override
  String get st_running => 'در حال اجرا';

  @override
  String get st_paused => 'متوقف موقت';

  @override
  String get st_finalizing => 'در حال جمع‌بندی';

  @override
  String get st_done => 'کامل';

  @override
  String get st_cancelled => 'لغو شد';

  @override
  String get st_failed => 'شکست';

  @override
  String get st_queued => 'در صف';

  @override
  String get lc_research => 'پژوهش';

  @override
  String get lc_validation => 'اعتبارسنجی';

  @override
  String get lc_forward_test => 'آزمون پیشرو';

  @override
  String get lc_active => 'فعال';

  @override
  String get lc_stopped => 'متوقف';

  @override
  String get lc_retired => 'بازنشسته';

  @override
  String get fam_all => 'همه';

  @override
  String get fam_trend => 'روند';

  @override
  String get fam_mean_reversion => 'بازگشت به میانگین';

  @override
  String get fam_learning => 'یادگیرنده';

  @override
  String get fam_hybrid => 'ترکیبی';

  @override
  String get fam_benchmark => 'معیار مقایسه';

  @override
  String get bSubtitle =>
      'در چند قدم ساده. مقدارهای پیش‌فرض امن‌اند؛ فقط آنچه برایتان مهم است را تغییر دهید.';

  @override
  String get bStep0 => 'شروع';

  @override
  String get bStep1 => 'ایده';

  @override
  String get bStep2 => 'داده';

  @override
  String get bStep3 => 'الگوریتم';

  @override
  String get bStep4 => 'پول و هزینه';

  @override
  String get bStep5 => 'بررسی و اجرا';

  @override
  String get bWhat => 'چه کاری می‌خواهید انجام دهید؟';

  @override
  String get tplQuick => 'آزمون سریع یک الگوریتم';

  @override
  String get tplQuickDesc =>
      'یک الگوریتم را با تنظیمات فعلی‌اش روی داده تازه امتحان کنید.';

  @override
  String get tplQuickMeta => '۱ نامزد';

  @override
  String get tplSearch => 'یافتن بهترین تنظیمات';

  @override
  String get tplSearchDesc =>
      'چند ترکیب از تنظیمات را امتحان کنید و ببینید کدام پایدارتر است.';

  @override
  String get tplSearchMeta => 'ده‌ها اجرا · همه ثبت می‌شوند';

  @override
  String get tplIdea => 'سنجش یک ایده تازه';

  @override
  String get tplIdeaDesc => 'یک تنظیم را عوض کنید و دو نسخه را کنار هم بسنجید.';

  @override
  String get tplIdeaMeta => '۲ نامزد · مقایسه کنار هم';

  @override
  String get bIdeaTitle => 'چه چیزی را می‌خواهید بسنجید؟';

  @override
  String get bName => 'نام آزمایش';

  @override
  String get bHypothesis => 'ایده شما در یک جمله';

  @override
  String get bHypothesisHelp =>
      'مثال: «اگر فقط در بازار کم‌نوسان معامله کنیم، زیان‌های بزرگ کمتر می‌شود.»';

  @override
  String get bFalsifier => 'چه نتیجه‌ای یعنی ایده درست نبود؟';

  @override
  String get bFalsifierHelp =>
      'این را قبل از دیدن نتیجه بنویسید تا بعداً خودتان را قانع نکنید.';

  @override
  String get bGoal => 'مهم‌ترین هدف';

  @override
  String get goalNet => 'بیشترین بازده با سقف افت سرمایه';

  @override
  String get goalDd => 'کمترین افت با حداقل سود';

  @override
  String get goalStable => 'بهترین نسبت شارپ';

  @override
  String get bDataTitle => 'روی چه بازار و دوره‌ای؟';

  @override
  String get bTimeframe => 'بازه زمانی هر کندل';

  @override
  String get bDatasets => 'نسخه‌های داده (یکی برای هر جفت)';

  @override
  String get bDatasetsEmpty =>
      'برای این تایم‌فریم نسخه‌ای نیست؛ از صفحه داده وارد کنید.';

  @override
  String get bAlgoTitle => 'کدام الگوریتم؟';

  @override
  String get bParamsTitle => 'کدام تنظیمات امتحان شوند؟';

  @override
  String get bParam => 'تنظیم';

  @override
  String get bParamDefault => 'پیش‌فرض';

  @override
  String get bParamValues => 'مقدارها (با ویرگول)';

  @override
  String get bParamValuesHelp => 'خالی یعنی همان پیش‌فرض';

  @override
  String get bNoParams => 'این الگوریتم تنظیمی برای جست‌وجو ندارد.';

  @override
  String get bMoneyTitle => 'پول و هزینه‌ها';

  @override
  String bRoundTrip(String pct) {
    return 'هر معامله کامل (خرید و فروش) با این تنظیمات حدود $pct هزینه دارد؛ الگوریتم باید در هر معامله بیش از این سود ناخالص بسازد.';
  }

  @override
  String get bReviewTitle => 'بررسی نهایی';

  @override
  String get bAdvanced => 'تنظیمات پیشرفته';

  @override
  String get bAdvancedHelp =>
      'این‌ها پیش‌فرض‌های امن هستند و معمولاً نیازی به تغییر ندارند.';

  @override
  String get bMaxDd => 'سقف افت سرمایه';

  @override
  String get bMinTrades => 'حداقل معامله بسته';

  @override
  String get bMinReturn => 'حداقل بازده';

  @override
  String get bSearchMode => 'روش جست‌وجو';

  @override
  String get modeGrid => 'شبکه‌ای (همه ترکیب‌ها)';

  @override
  String get modeRandom => 'تصادفی با بذر';

  @override
  String get bSeed => 'بذر';

  @override
  String get bMaxAttempts => 'سقف تلاش‌ها';

  @override
  String get bMaxMinutes => 'سقف زمان';

  @override
  String get minutes => 'دقیقه';

  @override
  String get bBack => 'قبلی';

  @override
  String get bNext => 'بعدی';

  @override
  String get bRun => 'ثبت و اجرا';

  @override
  String get bSummary => 'آنچه تا الان انتخاب کرده‌اید';

  @override
  String bRuns(int n, int c) {
    return '$n اجرا · $c نامزد';
  }

  @override
  String bEta(String t) {
    return 'حدود $t';
  }

  @override
  String get bLockNote =>
      'پس از شروع، این تعریف قفل می‌شود. اگر بعداً چیزی را عوض کنید، آزمایش تازه‌ای با ارجاع به همین ساخته می‌شود.';

  @override
  String get bExisted =>
      'این آزمایش با همین تعریف قبلاً اجرا شده بود؛ همان را باز کردیم.';

  @override
  String get bDraftRestored => 'پیش‌نویس قبلی بازیابی شد.';

  @override
  String get bDraftClear => 'شروع از نو';

  @override
  String get errHypothesis => 'ایده و نتیجه ردکننده را بنویسید.';

  @override
  String get errDatasetsPerPair => 'برای هر جفت فقط یک نسخه داده انتخاب کنید.';

  @override
  String get errValues =>
      'عددهای مثبت با ویرگول؛ برای تنظیم‌های عدد صحیح فقط عدد صحیح.';

  @override
  String get qListEmpty => 'هنوز آزمایشی نیست. با «ساخت آزمایش» شروع کنید.';

  @override
  String get qNew => 'ساخت آزمایش';

  @override
  String get qColName => 'آزمایش';

  @override
  String get qColStatus => 'وضعیت';

  @override
  String get qColProgress => 'پیشرفت';

  @override
  String get qColCreated => 'شروع';

  @override
  String get qPause => 'توقف موقت';

  @override
  String get qResume => 'ادامه';

  @override
  String get qCancel => 'لغو آزمایش';

  @override
  String get qCancelConfirm =>
      'تلاش‌های در صف لغو می‌شوند و آزمایش پایان می‌یابد. همه تلاش‌های انجام‌شده ثبت می‌مانند. ادامه می‌دهید؟';

  @override
  String get qPauseConfirm =>
      'تلاش‌های در حال اجرا تمام می‌شوند ولی تلاش تازه‌ای شروع نمی‌شود تا ادامه دهید. ادامه می‌دهید؟';

  @override
  String get qProgress => 'پیشرفت';

  @override
  String get qAttempts => 'تلاش';

  @override
  String get qRemaining => 'زمان باقی‌مانده تخمینی';

  @override
  String get qAllRecorded =>
      'همه تلاش‌ها، حتی شکست‌خورده و لغوشده، ثبت و شمرده می‌شوند.';

  @override
  String get qBudgetAttempts => 'تلاش‌ها از بودجه';

  @override
  String get qBudgetTime => 'زمان مصرف‌شده';

  @override
  String get qBudgetCpu => 'سهم CPU پژوهش';

  @override
  String get qCacheRate => 'نرخ استفاده از کش';

  @override
  String get qBest => 'بهترین نتیجه واجد شرایط تا اینجا';

  @override
  String get qTabAll => 'همه';

  @override
  String get qColParams => 'پارامترها';

  @override
  String get qColPair => 'جفت';

  @override
  String get qColReturn => 'بازده خالص';

  @override
  String get qColDd => 'بیشینه افت';

  @override
  String get qColTrades => 'معاملات';

  @override
  String get qColConstraints => 'محدودیت‌ها';

  @override
  String get qColCache => 'کش';

  @override
  String get qEligible => 'واجد شرایط';

  @override
  String qRejected(String why) {
    return 'رد: $why';
  }

  @override
  String qRuns(int n) {
    return '$n بار اجرا';
  }

  @override
  String get qResult => 'نتیجه';

  @override
  String qChosen(int n) {
    return 'نامزد برگزیده #$n';
  }

  @override
  String qChosenNote(int eligible, int cands, int attempts) {
    return 'از $eligible نامزد واجد شرایط در میان $cands نامزد و $attempts تلاش انتخاب شد؛ بخشی از برتری آن ممکن است شانسی باشد.';
  }

  @override
  String get qOpenReport => 'گزارش کامل نامزد برگزیده';

  @override
  String get qNone => 'نامزد واجد شرایطی نبود';

  @override
  String get qEmpty => 'تلاشی در این دسته نیست.';

  @override
  String get qNotFound => 'این آزمایش پیدا نشد.';

  @override
  String get libExperiment => 'آزمایش با نسخه انتخابی';

  @override
  String get libLatest => 'آخرین ارزیابی';

  @override
  String get libNone => '—';

  @override
  String get libSelected => 'الگوریتم انتخاب‌شده';

  @override
  String get libRecipe => 'دستور ساخت (نسخه جاری)';

  @override
  String get libVersions => 'تاریخچه نسخه‌ها';

  @override
  String get libLockNote =>
      'قواعد و پارامترهای نسخه فعال قفل‌اند. هر تغییر در قواعد یا پارامترها نسخه تازه می‌سازد.';

  @override
  String libMoveTo(String state) {
    return 'انتقال به «$state»';
  }

  @override
  String libConfirm(String version, String from, String to) {
    return 'وضعیت $version از «$from» به «$to» تغییر می‌کند و این تصمیم ثبت می‌شود.';
  }

  @override
  String get libConfirmActive =>
      ' اگر نسخه فعال دیگری از همین الگوریتم باشد، متوقف می‌شود.';

  @override
  String get libNote => 'یادداشت (چرا؟)';

  @override
  String get libHistory => 'رویدادها';

  @override
  String get libHistoryNewer => 'رویدادهای جدیدتر';

  @override
  String get libHistoryOlder => 'رویدادهای قدیمی‌تر';

  @override
  String get actorUser => 'کاربر';

  @override
  String get actorSystem => 'سیستم';

  @override
  String get actorUnknown => 'ثبت‌کننده نامشخص';

  @override
  String lSubtitle(String hour, int bars) {
    return 'بازآموزی روزانه $hour UTC · حداقل داده تازه $bars کندل · ارتقا فقط با تأیید شما';
  }

  @override
  String get lSubtitleOff =>
      'بازآموزی خودکار خاموش است؛ چرخه را دستی اجرا کنید · ارتقا فقط با تأیید شما';

  @override
  String get lConfig => 'تنظیم زمان‌بندی و بودجه';

  @override
  String get lRunNow => 'اجرای چرخه اکنون';

  @override
  String lStarted(int id) {
    return 'چرخه #$id شروع شد.';
  }

  @override
  String get lCurrent => 'چرخه جاری';

  @override
  String lStage(String stage) {
    return 'مرحله: $stage';
  }

  @override
  String lForwardDay(int d, int n) {
    return 'روز $d از $n';
  }

  @override
  String get ls_collect => 'گردآوری داده';

  @override
  String get ls_labels => 'برچسب‌های آماده';

  @override
  String get ls_generate => 'ساخت نامزد';

  @override
  String get ls_train => 'آموزش';

  @override
  String get ls_walk_forward => 'ارزیابی گام‌به‌گام';

  @override
  String get ls_forward_test => 'آزمون پیشرو';

  @override
  String get ls_decision => 'تصمیم ارتقا';

  @override
  String get lst_done => 'انجام شد';

  @override
  String get lst_running => 'در جریان';

  @override
  String get lst_waiting => 'در جریان';

  @override
  String get lst_waiting_you => 'منتظر شما';

  @override
  String get lst_pending => 'منتظر';

  @override
  String get lst_skipped => 'انجام نشد';

  @override
  String get lo_skipped => 'پرش';

  @override
  String get lo_failed => 'شکست';

  @override
  String get lo_not_better => 'نامزد بهتر نیست';

  @override
  String get lo_gate_failed => 'رد در دروازه';

  @override
  String get lo_recommended => 'پیشنهاد ارتقا · منتظر تأیید شما';

  @override
  String get lo_approved => 'ارتقا با تأیید شما';

  @override
  String get lo_rejected => 'رد با تصمیم شما';

  @override
  String get lo_running => 'در جریان';

  @override
  String get lChampion => 'قهرمان (نسخه فعال)';

  @override
  String get lChampionBaseline => 'قهرمان (نسخه پایه، بی‌مدل فعال)';

  @override
  String get lChallenger => 'رقیب';

  @override
  String lModelSince(String id, String date) {
    return 'مدل $id · آموزش تا $date';
  }

  @override
  String get lBaselineDesc =>
      'هنوز مدل فعالی نیست؛ دستور همین نسخه در لحظه انجماد آموزش دید.';

  @override
  String lChange(String change, int seq) {
    return 'تغییر: $change · نامزد #$seq';
  }

  @override
  String get lFwdReturn => 'بازده خالص پیشرو';

  @override
  String get lWalkReturn => 'بازده گام‌به‌گام';

  @override
  String get lMaxDd => 'بیشینه افت';

  @override
  String get lTrades => 'معاملات';

  @override
  String get lFees => 'هزینه';

  @override
  String get lNoChallenger => 'هنوز رقیبی انتخاب نشده.';

  @override
  String get lGate => 'دروازه ارتقا (ازپیش‌ثبت‌شده)';

  @override
  String get gPass => 'قبول';

  @override
  String get gFail => 'رد';

  @override
  String get gPending => 'در انتظار';

  @override
  String get lGateEmpty => 'دروازه پس از ارزیابی گام‌به‌گام سنجیده می‌شود.';

  @override
  String get lApprove => 'تأیید ارتقا (پس از دروازه)';

  @override
  String get lReject => 'رد نامزد';

  @override
  String lApproveConfirm(String from, String change, String model) {
    return 'نسخه فعال «$from» کنار می‌رود و دستور رقیب (تغییر «$change») با مدل $model نسخه فعال می‌شود. جفت فعلی برای بازگشت نگه داشته می‌شود.';
  }

  @override
  String get lRejectConfirm =>
      'رقیب کنار گذاشته می‌شود و نسخه و مدل فعال هیچ تغییری نمی‌کنند.';

  @override
  String get lNone => 'هیچ';

  @override
  String get lHistory => 'تاریخچه چرخه‌ها';

  @override
  String get hCycle => 'چرخه';

  @override
  String get hTrigger => 'محرک';

  @override
  String get hCands => 'نامزدها';

  @override
  String get hBest => 'بهترین رقیب (پیشرو)';

  @override
  String get hDecision => 'تصمیم';

  @override
  String get trig_schedule => 'زمان‌بندی';

  @override
  String get trig_manual => 'دستی';

  @override
  String get lHistoryNote =>
      'پایان چرخه با «نامزد بهتر نیست» خروجی عادی است. داده پیشرویی که در تصمیم استفاده شده، در چرخه بعد فقط داده آموزش است.';

  @override
  String get lHistoryEmpty =>
      'هنوز چرخه‌ای اجرا نشده. «اجرای چرخه اکنون» را بزنید.';

  @override
  String get lModels => 'ثبت مدل‌ها';

  @override
  String get ms_active => 'فعال';

  @override
  String get ms_challenger => 'رقیب';

  @override
  String get ms_baseline => 'پایه';

  @override
  String get ms_archived => 'بایگانی';

  @override
  String get lModelsEmpty => 'هنوز مدلی ذخیره نشده.';

  @override
  String get lRollback => 'بازگشت به مدل پیشین';

  @override
  String get lRollbackConfirm =>
      'نسخه و مدل فعال به جفت پیش از آخرین ارتقا برمی‌گردند. این تصمیم ثبت می‌شود.';

  @override
  String get lBudget => 'بودجه چرخه';

  @override
  String get bCpu => 'CPU';

  @override
  String get bBars => 'کندل‌ها (حافظه)';

  @override
  String get bCands => 'نامزدها';

  @override
  String lCandidates(int n) {
    return 'همه نامزدهای این چرخه ($n)';
  }

  @override
  String get cChange => 'تغییر';

  @override
  String get cWins => 'برد در گام‌ها';

  @override
  String get lcAlgorithm => 'الگوریتم';

  @override
  String get lcEnabled => 'اجرای خودکار روزانه';

  @override
  String get lcHour => 'ساعت شروع (UTC)';

  @override
  String get lcLookback => 'بازه داده (روز)';

  @override
  String get lcFresh => 'حداقل کندل تازه';

  @override
  String get lcFolds => 'گام‌های ارزیابی';

  @override
  String get lcCands => 'سقف نامزدها';

  @override
  String get lcCpu => 'بودجه CPU (دقیقه)';

  @override
  String get lcBars => 'سقف کندل‌ها';

  @override
  String get lcGate => 'دروازه — پیش از هر چرخه ثبت و قفل می‌شود';

  @override
  String get lcMaxDd => 'سقف افت سرمایه';

  @override
  String get lcTrades => 'حداقل معامله پیشرو';

  @override
  String get lcFwdDays => 'طول آزمون پیشرو (روز)';

  @override
  String get lcImprove => 'حداقل بهبود بازده';

  @override
  String get lcDdDeg => 'حداکثر بدتر شدن افت';

  @override
  String get lcWins => 'حداقل برد در گام‌ها';

  @override
  String get lcPoints => 'واحد درصد';

  @override
  String get lcSaved => 'تنظیمات ذخیره شد؛ از چرخه بعد اعمال می‌شود.';

  @override
  String get save => 'ذخیره';

  @override
  String get navAiAgent => 'AI Agent';

  @override
  String get aiAgentSubtitle => 'مدیریت اتصال‌ها، مدل‌ها و سقف روزانهٔ تحلیل';

  @override
  String get aiAgentKey => 'کلید API';

  @override
  String get aiAgentKeyReady => 'کلید در موتور ثبت شده است.';

  @override
  String get aiAgentKeyMissing => 'کلید ثبت نشده است.';

  @override
  String get aiAgentEncryptionMissing =>
      'راز رمزگذاری TRADINGLAB_AI_AGENT_ENCRYPTION_KEY را در محیط موتور تنظیم کنید.';

  @override
  String get aiAgentSaveKey => 'بررسی و ثبت کلید';

  @override
  String get aiAgentRemoveKey => 'حذف کلید';

  @override
  String get aiAgentConfirmRemove =>
      'با حذف کلید، AvalAI غیرفعال می‌شود و انتخاب مدل‌ها پاک می‌شود.';

  @override
  String get aiAgentTestConnection => 'تست اتصال و دریافت مدل‌ها';

  @override
  String get aiAgentConnected => 'فهرست مدل‌ها دریافت شد.';

  @override
  String get aiAgentNoModels => 'مدلی در فهرست اتصال پیدا نشد.';

  @override
  String get aiAgentSaved => 'تنظیمات ذخیره شد.';

  @override
  String get aiAgentEnable => 'فعال‌سازی AI Agent برای درخواست‌های دستی';

  @override
  String get aiAgentDefaultModel => 'مدل پیش‌فرض';

  @override
  String get aiAgentAllowedModels => 'مدل‌های مجاز';

  @override
  String get aiAgentSearchModels => 'جست‌وجوی مدل‌ها';

  @override
  String get aiAgentDaily => 'سقف درخواست پولی در روز UTC';

  @override
  String get aiAgentDailyHelp =>
      'با سقف صفر، فقط نتیجه‌های موجود در کش قابل دریافت‌اند.';

  @override
  String get aiAgentDraftDisclosure =>
      'متن پیش‌نویس به مدل و مقصد انتخاب‌شده ارسال می‌شود.';

  @override
  String get aiAgentAnalysisDisclosure =>
      'شواهد ثبت‌شده به مقصد مدل‌های انتخابی ارسال می‌شوند. هر مدل ممکن است یک درخواست از سهمیهٔ اتصال خود مصرف کند.';

  @override
  String get aiAgentAddConnection => 'افزودن اتصال';

  @override
  String get aiAgentEditConnection => 'ویرایش اتصال';

  @override
  String get aiAgentDeleteConnection => 'حذف اتصال';

  @override
  String get aiAgentConfirmDeleteConnection =>
      'کلید و تنظیمات این اتصال حذف می‌شوند.';

  @override
  String get aiAgentConnectionName => 'نام اتصال';

  @override
  String get aiAgentConnectionsEmpty => 'هنوز اتصالی ثبت نشده است.';

  @override
  String get aiAgentProtocol => 'نوع API';

  @override
  String get aiAgentBaseUrl => 'آدرس پایهٔ HTTPS';

  @override
  String get aiAgentPreset => 'تنظیم آماده';

  @override
  String get aiAgentCustom => 'سفارشی';

  @override
  String get aiAgentEnableConnection => 'فعال‌سازی اتصال';

  @override
  String get aiAgentConnectionEnabled => 'فعال';

  @override
  String get aiAgentConnectionDisabled => 'غیرفعال';

  @override
  String get aiAgentCatalogUnverified =>
      'فهرست مدل‌ها تأیید نشده است. می‌توانید شناسهٔ مدل را دستی وارد کنید.';

  @override
  String get aiAgentManualModel => 'شناسهٔ مدل';

  @override
  String get aiAgentAddModel => 'افزودن مدل';

  @override
  String get aiAgentRemoveModel => 'حذف مدل';

  @override
  String get aiAgentJsonMode => 'JSON ساده';

  @override
  String get aiAgentLegacyTokenLimit => 'ارسال سقف با max_tokens';

  @override
  String get aiAgentUnknownUsage => 'مصرف توکن نامشخص است.';

  @override
  String get aiAgentSelectModels => 'یک تا سه مدل برای تحلیل انتخاب کنید.';

  @override
  String get aiAgentRunAnalysis => 'اجرای تحلیل';

  @override
  String get aiAgentCompareModels => 'مقایسهٔ مدل‌ها';

  @override
  String get aiAgentConfirmAnalysis =>
      'اجرای تحلیل با مدل‌های انتخابی را تأیید می‌کنید؟';

  @override
  String get aiAgentConfirmExtended =>
      'مدل به سقف خروجی رسید. اجرای دوباره با سقف ۲۰۴۸ توکن ممکن است یک درخواست دیگر از سهمیه مصرف کند.';

  @override
  String get aiAgentExtendedRetry => 'اجرای دوباره با سقف بیشتر';

  @override
  String get aiAgentOutputLimit => 'پاسخ مدل به سقف توکن رسید و کامل نشد.';

  @override
  String get aiAgentFollowUp => 'بررسی بعدی';

  @override
  String get aiAgentEvidence => 'شواهد ثبت‌شده';

  @override
  String get aiAgentMissing => 'داده موجود نیست';

  @override
  String get aiAgentNoEvidence =>
      'هیچ معیار معتبر خارج از نمونه برای تحلیل مدل ثبت نشده است.';

  @override
  String get aiAgentReturn => 'بازده خارج از نمونه';

  @override
  String get aiAgentDrawdown => 'افت سرمایه';

  @override
  String get aiAgentClosedTrades => 'معاملات بسته';

  @override
  String get aiAgentInsufficientSample => 'نمونهٔ ناکافی';

  @override
  String get aiAgentCandleOpen => 'باز';

  @override
  String get aiAgentCandleHigh => 'بیشینه';

  @override
  String get aiAgentCandleLow => 'کمینه';

  @override
  String get aiAgentCandleClose => 'بسته';

  @override
  String get libLearningNote =>
      'الگوریتم یادگیرنده: در چرخه یادگیری آموزش و آزموده می‌شود، نه در آزمایش.';

  @override
  String get libActiveModel => 'مدل فعال';

  @override
  String chartSub(String title, String pair) {
    return 'اجرای «$title» روی $pair · اندیکاتورها از موتور Go';
  }

  @override
  String chartSubLive(String pair) {
    return '$pair · داده خام · اندیکاتورها از موتور Go';
  }

  @override
  String get chartSource => 'لایه اجرا';

  @override
  String get chartNoSource => 'بدون لایه (داده خام)';

  @override
  String get chartPair => 'جفت';

  @override
  String get chartTimeframe => 'بازه';

  @override
  String get chartIndicators => 'اندیکاتورها';

  @override
  String get chartStrategyLines => 'خطوط خود راهبرد';

  @override
  String chartBarsCut(int n, int total) {
    return '$n کندل آخر از $total';
  }

  @override
  String get chartEmpty =>
      'برای این جفت و بازه کندلی نیست؛ از صفحه داده وارد کنید.';

  @override
  String get chartDecision => 'تصمیم انتخاب‌شده';

  @override
  String get chartPick =>
      'روی یک نشانگر در نمودار بزنید یا با دکمه‌ها بین تصمیم‌ها جابه‌جا شوید.';

  @override
  String get chartNoMarks => 'این لایه روی این جفت تصمیمی ندارد.';

  @override
  String get chartPrev => 'تصمیم قبلی';

  @override
  String get chartNext => 'تصمیم بعدی';

  @override
  String chartMarkOf(int i, int n) {
    return '$i از $n';
  }

  @override
  String get chartReplay => 'بازپخش کندل‌به‌کندل (فاز بعد)';

  @override
  String get chartBack => 'بازگشت به گزارش';

  @override
  String get mk_entry => 'ورود خرید';

  @override
  String get mk_exit => 'خروج';

  @override
  String get mk_rejected => 'سیگنال ردشده';

  @override
  String get dTime => 'زمان تصمیم';

  @override
  String get dRef => 'قیمت مرجع';

  @override
  String get dOutcome => 'نتیجه';

  @override
  String get dTarget => 'هدف موقعیت';

  @override
  String get dModel => 'مدل';

  @override
  String get dRecipe => 'نسخه دستور';

  @override
  String get dDetail => 'جزئیات';

  @override
  String get oc_filled => 'اجرا شد';

  @override
  String get oc_rejected => 'رد شد';

  @override
  String get oc_expired => 'منقضی شد';

  @override
  String get reportOnChart => 'نمایش روی نمودار';

  @override
  String get homeImport => 'واردسازی داده';

  @override
  String get homeNewExperiment => 'آزمایش تازه';

  @override
  String get homeChampion => 'نسخه فعال (قهرمان)';

  @override
  String get homeChampionNone => 'هنوز نسخه فعالی نیست';

  @override
  String homeChampionModel(String id, String date) {
    return 'مدل $id · آموزش تا $date';
  }

  @override
  String get homeChampionNoModel => 'مدل فعالی ثبت نشده';

  @override
  String get homeNextCycle => 'چرخه بعدی بازآموزی';

  @override
  String get homeScheduleOff => 'خاموش';

  @override
  String homeFresh(int n) {
    return 'حداقل داده تازه: $n کندل';
  }

  @override
  String get homeQueue => 'صف اجرا';

  @override
  String homeQueueValue(int running, int queued) {
    return '$running در حال اجرا · $queued در صف';
  }

  @override
  String homeQueueSub(int n) {
    return '$n آزمایش باز';
  }

  @override
  String get homeData => 'سلامت داده';

  @override
  String homeDataValue(int pairs, int issues) {
    return '$pairs جفت · $issues هشدار';
  }

  @override
  String homeDataLive(int s) {
    return 'آخرین کندل زنده: $s ثانیه پیش';
  }

  @override
  String get homeDataOff => 'داده زنده خاموش است';

  @override
  String get homeLastCycle => 'آخرین چرخه یادگیری';

  @override
  String homeCycleMeta(int id, String trigger, String date) {
    return 'چرخه #$id · محرک: $trigger · $date';
  }

  @override
  String get homeCycleDetails => 'جزئیات چرخه';

  @override
  String homeCycleCands(int n) {
    return '$n نامزد';
  }

  @override
  String get homeNoCycle => 'هنوز چرخه یادگیری اجرا نشده.';

  @override
  String get homeRecent => 'آزمایش‌های اخیر';

  @override
  String get homeAllExperiments => 'همه آزمایش‌ها';

  @override
  String get homeNoExperiments => 'هنوز آزمایشی ندارید.';

  @override
  String get homeAlerts => 'هشدارها';

  @override
  String get homeNoAlerts => 'هشداری نیست.';

  @override
  String get alertData => 'کیفیت داده';

  @override
  String get alertHoldout => 'اعتبار آزمایش';

  @override
  String alertHoldoutText(String title, int n) {
    return 'آزمون نهایی «$title» $n بار دیده شده است؛ دیگر دست‌نخورده نیست.';
  }

  @override
  String get alertEngine => 'موتور';

  @override
  String get lcHelpHour =>
      'چرخه روزانه پس از این ساعت (به وقت UTC) شروع می‌شود.';

  @override
  String get lcHelpLookback =>
      'بازه داده‌ای که هر چرخه برای آموزش و ارزیابی می‌خواند.';

  @override
  String get lcHelpFresh =>
      'اگر پس از آخرین تصمیم این تعداد کندل تازه نیامده باشد، چرخه با دلیلِ ثبت‌شده رد می‌شود.';

  @override
  String get lcHelpFolds =>
      'تعداد گام‌های ارزیابی گام‌به‌گام؛ هر گام با گذشته خودش آموزش می‌بیند.';

  @override
  String get lcHelpCands =>
      'بیشینه نامزدهایی که هر چرخه می‌سازد؛ همه ثبت می‌شوند.';

  @override
  String get lcHelpCpu =>
      'زمان پژوهش مجاز هر چرخه؛ نامزدهای بیرون از بودجه «لغو» ثبت می‌شوند.';

  @override
  String get lcHelpBars => 'سقف حافظه: بیشینه کندل‌هایی که یک چرخه بار می‌کند.';

  @override
  String get lcHelpMaxDd =>
      'رقیبی که در ارزیابی یا آزمون پیشرو بیش از این افت کند، رد می‌شود.';

  @override
  String get lcHelpTrades => 'با معاملات کمتر، نتیجه پیشرو قابل اتکا نیست.';

  @override
  String get lcHelpFwd =>
      'مدت آزمون رقیب روی داده تازه، کنار قهرمان، پیش از هر تصمیم.';

  @override
  String get lcHelpImprove =>
      'رقیب باید در دوره پیشرو دست‌کم این مقدار بازده بیشتری از قهرمان بسازد.';

  @override
  String get lcHelpDdDeg => 'افت سرمایه رقیب حداکثر این مقدار بیشتر از قهرمان.';

  @override
  String get lcHelpWins =>
      'در دست‌کم این تعداد گام ارزیابی، سود رقیب از قهرمان بیشتر باشد.';
}
