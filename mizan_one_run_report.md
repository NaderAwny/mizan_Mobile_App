# Mizan One-Run Refactor Report

- Date: 2026-12-07T16:42:50
- Backup: `.mizan_one_run_backup/20261207_164236`
- Files changed: 6

## Applied / skipped operations
- تم: HomeView state fields
- تم: نقل تهيئة Profile إلى نطاقه المحلي
- تم: إلغاء MultiBlocProvider من HomeView
- تم: إضافة DI إلى HomeDashboardTab
- تم: تحويل HomeDashboardTab إلى Stateful لإدارة Cubits محلياً
- تم: توصيل RefreshIndicator بمراجع Cubits المحلية
- تم: نطاق GetProfileCubit حول Header فقط
- تم: نطاق StatisticsCubit حول قسم الإحصائيات فقط
- تم: نطاق GetListTransactionCubit حول آخر العمليات فقط
- تم: عزل رسم كل TransactionItemTile داخل RepaintBoundary
- تم: تحويل Providers شاشة المساعد إلى BlocProvider متداخلين
- تم: تحويل Providers شاشة Profile إلى BlocProvider متداخلين
- تم: تحويل Providers شاشة Voice Notes إلى BlocProvider متداخلين

## Validation
### dart format — exit code 127
```text
Command not found: dart
```

### flutter analyze — exit code 127
```text
Command not found: flutter
```

## Remaining review findings
- `lib/presentation/auth_verification/verify_otp_cubit/verify_otp_cubit.dart`: احتمال emit بعد await بدون فحص isClosed؛ راجع كل method يدوياً.
- `lib/presentation/logout/logout_cubit/logout_cubit.dart`: احتمال emit بعد await بدون فحص isClosed؛ راجع كل method يدوياً.
- `lib/presentation/register/cubit/register_cubit.dart`: احتمال emit بعد await بدون فحص isClosed؛ راجع كل method يدوياً.
- `lib/presentation/select_user_type/select_user_type_cubit/select_user_type_cubit.dart`: احتمال emit بعد await بدون فحص isClosed؛ راجع كل method يدوياً.

## Important performance note
- RepaintBoundary يعزل الرسم فقط؛ لا يضمن اختفاء Raster/UI jank.
- Home recent transactions تعرض 5 عناصر داخل Column؛ لا يوجد ListView داخلية متداخلة في هذا الملف.
- يجب إعادة القياس على جهاز حقيقي بوضع profile أثناء idle والتمرير وRefreshIndicator.
- السكربت لا يغيّر AnimationController durations أو curves تلقائياً لأن تغييرها قد يغيّر UX.
