import 'package:flutter/material.dart';
import 'package:mizan/app/utils/date_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/data/request/transaction_request/transaction_request.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/operations/quick_transaction_args.dart';
import 'package:mizan/presentation/operations/widgets/contact_picker_bottom_sheet.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/constants_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/transactions/transaction_form_cubit/transaction_form_cubit.dart';
import 'package:mizan/presentation/transactions/transaction_form_cubit/transaction_form_state.dart';

class QuickPurchaseView extends StatelessWidget {
  final QuickTransactionArgs? args;

  const QuickPurchaseView({super.key, this.args});

  @override
  Widget build(BuildContext context) {
    final QuickTransactionArgs? effectiveArgs =
        args ??
        (ModalRoute.of(context)?.settings.arguments is QuickTransactionArgs
            ? ModalRoute.of(context)!.settings.arguments as QuickTransactionArgs
            : null);

    return BlocProvider<TransactionFormCubit>(
      create: (_) => getIt<TransactionFormCubit>(),
      child: _QuickPurchaseScreen(args: effectiveArgs),
    );
  }
}

class _QuickPurchaseScreen extends StatefulWidget {
  final QuickTransactionArgs? args;

  const _QuickPurchaseScreen({this.args});

  @override
  State<_QuickPurchaseScreen> createState() => _QuickPurchaseScreenState();
}

class _PurchaseInstallmentEntry {
  final TextEditingController amountController;
  final ValueNotifier<DateTime> dueDateNotifier;

  _PurchaseInstallmentEntry({required double amount, required DateTime dueDate})
    : amountController = TextEditingController(
        text: amount > 0 ? amount.toStringAsFixed(0) : '',
      ),
      dueDateNotifier = ValueNotifier<DateTime>(dueDate);

  void dispose() {
    amountController.dispose();
    dueDateNotifier.dispose();
  }
}

class _QuickPurchaseScreenState extends State<_QuickPurchaseScreen> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Reactive fine-grained form state (avoid whole-screen setState rebuilds)
  final ValueNotifier<double> _amountNotifier = ValueNotifier<double>(0.0);
  late final ValueNotifier<({String? id, String? name, bool isVip})>
  _partyNotifier;
  final ValueNotifier<DateTime> _transactionDateNotifier =
      ValueNotifier<DateTime>(DateTime.now());
  final ValueNotifier<bool> _isCashNotifier = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _isInstallmentNotifier = ValueNotifier<bool>(false);
  final ValueNotifier<String> _installmentPlanModeNotifier =
      ValueNotifier<String>("Automatic"); // "Automatic" | "Custom"
  final ValueNotifier<int> _installmentCountNotifier = ValueNotifier<int>(3);
  String _frequency = "Monthly"; // "Weekly" | "Monthly" | "Yearly"
  final ValueNotifier<DateTime> _firstInstallmentDateNotifier =
      ValueNotifier<DateTime>(DateTime.now().add(const Duration(days: 30)));
  final ValueNotifier<List<_PurchaseInstallmentEntry>> _customEntriesNotifier =
      ValueNotifier<List<_PurchaseInstallmentEntry>>(
        const <_PurchaseInstallmentEntry>[],
      );
  final ValueNotifier<double> _customSumNotifier = ValueNotifier<double>(0.0);

  final List<num> _quickAmountChips = <num>[100, 250, 500, 1000, 2500];

  @override
  void initState() {
    super.initState();
    _partyNotifier = ValueNotifier<({String? id, String? name, bool isVip})>((
      id: widget.args?.contactId,
      name: widget.args?.contactName,
      isVip: widget.args?.isVip ?? false,
    ));
    _amountController.addListener(_onAmountControllerChanged);
    _initCustomInstallments();
  }

  void _onAmountControllerChanged() {
    final double parsed = double.tryParse(_amountController.text.trim()) ?? 0.0;
    if (_amountNotifier.value != parsed) {
      _amountNotifier.value = parsed;
    }
  }

  void _initCustomInstallments() {
    for (_PurchaseInstallmentEntry entry in _customEntriesNotifier.value) {
      entry.dispose();
    }
    final double total = double.tryParse(_amountController.text) ?? 0.0;
    final double half = total > 0 ? total / 2 : 0.0;
    _customEntriesNotifier.value = <_PurchaseInstallmentEntry>[
      _PurchaseInstallmentEntry(
        amount: half,
        dueDate: DateTime.now().add(const Duration(days: 30)),
      ),
      _PurchaseInstallmentEntry(
        amount: half,
        dueDate: DateTime.now().add(const Duration(days: 60)),
      ),
    ];
    _refreshCustomSum();
  }

  void _refreshCustomSum() {
    _customSumNotifier.value = _totalCustomSum;
  }

  @override
  void dispose() {
    _amountController.removeListener(_onAmountControllerChanged);
    _amountController.dispose();
    _noteController.dispose();
    _amountNotifier.dispose();
    _partyNotifier.dispose();
    _transactionDateNotifier.dispose();
    _isCashNotifier.dispose();
    _isInstallmentNotifier.dispose();
    _installmentPlanModeNotifier.dispose();
    _installmentCountNotifier.dispose();
    _firstInstallmentDateNotifier.dispose();
    for (_PurchaseInstallmentEntry entry in _customEntriesNotifier.value) {
      entry.dispose();
    }
    _customEntriesNotifier.dispose();
    _customSumNotifier.dispose();
    super.dispose();
  }

  void _setAmount(num amount) {
    _amountController.text = amount.toString();
    _amountNotifier.value = amount.toDouble();
    if (_isInstallmentNotifier.value &&
        _installmentPlanModeNotifier.value == "Custom") {
      _recalculateCustomInstallments(amount.toDouble());
    }
  }

  void _recalculateCustomInstallments(double totalAmount) {
    final List<_PurchaseInstallmentEntry> entries =
        _customEntriesNotifier.value;
    if (entries.isEmpty) return;
    final int count = entries.length;
    final double split = (totalAmount / count).roundToDouble();
    for (int i = 0; i < count; i++) {
      entries[i].amountController.text = split.toStringAsFixed(0);
    }
    _refreshCustomSum();
  }

  double get _totalCustomSum {
    double sum = 0.0;
    for (_PurchaseInstallmentEntry e in _customEntriesNotifier.value) {
      sum += double.tryParse(e.amountController.text) ?? 0.0;
    }
    return sum;
  }

  Future<void> _pickTransactionDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _transactionDateNotifier.value,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: ColorManager.secondary,
              onPrimary: ColorManager.white,
              onSurface: ColorManager.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && mounted) {
      _transactionDateNotifier.value = picked;
    }
  }

  Future<void> _pickFirstInstallmentDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _firstInstallmentDateNotifier.value,
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: ColorManager.secondary,
              onPrimary: ColorManager.white,
              onSurface: ColorManager.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && mounted) {
      _firstInstallmentDateNotifier.value = picked;
    }
  }

  Future<void> _pickContact() async {
    final ({String? id, String? name, bool isVip}) currentParty =
        _partyNotifier.value;
    final ContactPickerResult? result = await ContactPickerBottomSheet.show(
      context,
      selectedContactId: currentParty.id,
      selectedName: currentParty.name,
    );
    if (result != null && mounted) {
      _partyNotifier.value = (
        id: result.contactId,
        name: result.name,
        isVip: result.isVip,
      );
    }
  }

  void _submit() {
    FocusScope.of(context).unfocus();

    final num amount = num.tryParse(_amountController.text.trim()) ?? 0;
    final bool isInstallment = _isInstallmentNotifier.value;
    final String planMode = _installmentPlanModeNotifier.value;
    final ({String? id, String? name, bool isVip}) party = _partyNotifier.value;

    List<CustomInstallmentItem>? customItems;
    if (isInstallment && planMode == "Custom") {
      customItems = _customEntriesNotifier.value.map((
        _PurchaseInstallmentEntry e,
      ) {
        final num amt = num.tryParse(e.amountController.text.trim()) ?? 0;
        return CustomInstallmentItem(
          amount: amt,
          dueDate: e.dueDateNotifier.value.toIso8601String(),
        );
      }).toList();
    }

    final CreateTransactionRequest request = CreateTransactionRequest(
      contactId: party.id,
      partyName: party.name,
      type: "Purchase",
      amount: amount,
      paymentMethod: isInstallment
          ? "Deferred"
          : (_isCashNotifier.value ? "Cash" : "Credit"),
      transactionDate: transactionDateForRequest(
        _transactionDateNotifier.value,
      ),
      noteText: _noteController.text.trim().isEmpty
          ? null
          : _noteController.text.trim(),
      isInstallment: isInstallment,
      installmentPlanMode: isInstallment ? planMode : null,
      installmentCount: isInstallment && planMode == "Automatic"
          ? _installmentCountNotifier.value
          : null,
      frequency: isInstallment && planMode == "Automatic" ? _frequency : null,
      firstInstallmentDate: isInstallment && planMode == "Automatic"
          ? _firstInstallmentDateNotifier.value.toIso8601String()
          : null,
      customInstallments: customItems,
    );

    context.read<TransactionFormCubit>().submit(request);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransactionFormCubit, TransactionFormState>(
      listenWhen: (TransactionFormState prev, TransactionFormState curr) =>
          prev.flowState != curr.flowState ||
          (curr.isActionSuccess && !prev.isActionSuccess),
      listener: (BuildContext context, TransactionFormState state) {
        if (state.isActionSuccess) {
          FlowDialog.dismiss(context);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: ColorManager.success,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.r12.r),
                ),
                content: Row(
                  children: <Widget>[
                    Icon(
                      Icons.check_circle_rounded,
                      color: ColorManager.white,
                      size: AppSize.s20.r,
                    ),
                    SizedBox(width: AppSize.s8.w),
                    const Text(AppStrings.quickPurchaseViewText1),
                  ],
                ),
              ),
            );
            context.popOrGo(Routes.homeRoute, true);
          });
          return;
        }
        FlowDialog.handle(context, state.flowState);
      },
      child: _scaffold(_buildContent(context)),
    );
  }

  Widget _scaffold(Widget body) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: AppBar(
        backgroundColor: ColorManager.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: Padding(
          padding: EdgeInsets.all(AppPadding.p8.r),
          child: Container(
            decoration: BoxDecoration(
              color: ColorManager.surfaceVariant,
              shape: BoxShape.circle,
              border: Border.all(color: ColorManager.border),
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: Icon(
                Icons.arrow_forward_ios_rounded,
                color: ColorManager.textPrimary,
                size: AppSize.s16.r,
              ),
              onPressed: () => context.popOrGo(Routes.homeRoute),
            ),
          ),
        ),
        title: Text(
          AppStrings.contactProfileViewText5,
          style: getBoldStyle(
            color: ColorManager.textPrimary,
            fontSize: FontSize.s16,
          ),
        ),
        actions: <Widget>[
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: AppMargin.m12.w,
              vertical: AppMargin.m10.h,
            ),
            padding: EdgeInsets.all(AppPadding.p6.r),
            decoration: BoxDecoration(
              color: ColorManager.lightSecondary,
              borderRadius: BorderRadius.circular(AppRadius.r8.r),
            ),
            child: SvgPicture.asset(
              IconAssets.arrowUpRight,
              width: AppSize.s18.r,
              height: AppSize.s18.r,
              colorFilter: const ColorFilter.mode(
                ColorManager.secondary,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(child: body),
    );
  }

  Widget _buildContent(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p16.w,
        vertical: AppPadding.p16.h,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // ── 1. Amount Input Hero ────────────────────────────────────
            _buildAmountSection(),

            SizedBox(height: AppSize.s14.h),

            // ── 2. Quick Amount Chips ───────────────────────────────────
            _buildQuickAmountChips(),

            SizedBox(height: AppSize.s20.h),

            // ── 3. Supplier Picker ──────────────────────────────────────
            _buildSupplierField(),

            SizedBox(height: AppSize.s16.h),

            // ── 4. Date & Payment Method Row ────────────────────────────
            _buildDateAndPaymentRow(),

            SizedBox(height: AppSize.s16.h),

            // ── 5. Installment Switch Row ───────────────────────────────
            _buildInstallmentSwitchCard(),

            // ── 6. Expanded Installment Configuration ───────────────────
            ValueListenableBuilder<bool>(
              valueListenable: _isInstallmentNotifier,
              builder: (BuildContext context, bool isInstallment, _) {
                if (!isInstallment) return const SizedBox.shrink();
                return Padding(
                  padding: EdgeInsets.only(top: AppPadding.p14.h),
                  child: _buildInstallmentConfigSection(),
                );
              },
            ),

            SizedBox(height: AppSize.s16.h),

            // ── 7. Notes Field ──────────────────────────────────────────
            _buildNotesField(),

            SizedBox(height: AppSize.s28.h),

            // ── 8. Action Button ────────────────────────────────────────
            _buildSubmitButton(),

            SizedBox(height: AppSize.s24.h),
          ],
        ),
      ),
    );
  }

  // ── Amount Section ─────────────────────────────────────────────────────────
  Widget _buildAmountSection() {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: AppPadding.p20.h,
        horizontal: AppPadding.p16.w,
      ),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r20.r),
        border: Border.all(color: ColorManager.border),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: ColorManager.c081C1816,
            blurRadius: AppSize.s10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: <Widget>[
          Text(
            AppStrings.quickPurchaseViewText2,
            style: getMediumStyle(
              color: ColorManager.textSecondary,
              fontSize: FontSize.s13,
            ),
          ),
          SizedBox(height: AppSize.s8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: <Widget>[
              Text(
                AppConstants.defaultCurrency,
                style: getBoldStyle(
                  color: ColorManager.secondary,
                  fontSize: FontSize.s18,
                ),
              ),
              SizedBox(width: AppSize.s8.w),
              IntrinsicWidth(
                child: TextField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  textAlign: TextAlign.center,
                  style: getExtraBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s36,
                  ),
                  decoration: InputDecoration(
                    hintText: "0.0",
                    hintStyle: getExtraBoldStyle(
                      color: ColorManager.textTertiary.withAlpha(120),
                      fontSize: FontSize.s36,
                    ),
                    filled: true,
                    fillColor: ColorManager.surface,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                  ),

                  onChanged: (String val) {
                    final double parsed = double.tryParse(val.trim()) ?? 0.0;
                    _amountNotifier.value = parsed;
                    if (_isInstallmentNotifier.value &&
                        _installmentPlanModeNotifier.value == "Custom") {
                      _recalculateCustomInstallments(parsed);
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Quick Chips ────────────────────────────────────────────────────────────
  Widget _buildQuickAmountChips() {
    return ValueListenableBuilder<double>(
      valueListenable: _amountNotifier,
      builder: (BuildContext context, double currentAmount, _) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: _quickAmountChips.map((num chipAmount) {
              final bool isSelected = currentAmount == chipAmount.toDouble();
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: AppPadding.p4.w),
                child: ChoiceChip(
                  label: Text(
                    "$chipAmount ${AppConstants.defaultCurrency}",
                    style: getBoldStyle(
                      color: isSelected
                          ? ColorManager.white
                          : ColorManager.textSecondary,
                      fontSize: FontSize.s12,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: ColorManager.secondary,
                  backgroundColor: ColorManager.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.r12.r),
                    side: BorderSide(
                      color: isSelected
                          ? ColorManager.secondary
                          : ColorManager.border,
                    ),
                  ),
                  showCheckmark: false,
                  onSelected: (_) => _setAmount(chipAmount),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  // ── Supplier Field ─────────────────────────────────────────────────────────
  Widget _buildSupplierField() {
    return ValueListenableBuilder<({String? id, String? name, bool isVip})>(
      valueListenable: _partyNotifier,
      builder:
          (
            BuildContext context,
            ({String? id, String? name, bool isVip}) party,
            _,
          ) {
            final bool hasSelection =
                (party.id != null && party.id!.isNotEmpty) ||
                (party.name != null && party.name!.isNotEmpty);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  AppStrings.quickPurchaseViewText3,
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s13,
                  ),
                ),
                SizedBox(height: AppSize.s6.h),
                InkWell(
                  onTap: _pickContact,
                  borderRadius: BorderRadius.circular(AppRadius.r14.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppPadding.p14.w,
                      vertical: AppPadding.p14.h,
                    ),
                    decoration: BoxDecoration(
                      color: ColorManager.surface,
                      borderRadius: BorderRadius.circular(AppRadius.r14.r),
                      border: Border.all(
                        color: hasSelection
                            ? ColorManager.secondary
                            : ColorManager.border,
                        width: hasSelection ? 1.5 : 1.0,
                      ),
                    ),
                    child: Row(
                      children: <Widget>[
                        Container(
                          padding: EdgeInsets.all(AppPadding.p8.r),
                          decoration: BoxDecoration(
                            color: ColorManager.lightSecondary,
                            borderRadius: BorderRadius.circular(
                              AppRadius.r10.r,
                            ),
                          ),
                          child: SvgPicture.asset(
                            IconAssets.store,
                            width: AppSize.s16.r,
                            height: AppSize.s16.r,
                            colorFilter: const ColorFilter.mode(
                              ColorManager.secondary,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        SizedBox(width: AppSize.s10.w),
                        Expanded(
                          child: hasSelection
                              ? Row(
                                  children: <Widget>[
                                    Flexible(
                                      child: Text(
                                        party.name ??
                                            AppStrings.quickPurchaseViewText4,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: getBoldStyle(
                                          color: ColorManager.textPrimary,
                                          fontSize: FontSize.s14,
                                        ),
                                      ),
                                    ),
                                    if (party.isVip) ...<Widget>[
                                      SizedBox(width: AppSize.s6.w),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: AppPadding.p6.w,
                                          vertical: AppPadding.p2.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: ColorManager.lightSecondary,
                                          borderRadius: BorderRadius.circular(
                                            AppRadius.r4.r,
                                          ),
                                        ),
                                        child: Text(
                                          AppStrings.quickPurchaseViewText5,
                                          style: getBoldStyle(
                                            color: ColorManager.darkSecondary,
                                            fontSize: FontSize.s9,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                )
                              : Text(
                                  AppStrings.quickPurchaseViewText6,
                                  style: getRegularStyle(
                                    color: ColorManager.textTertiary,
                                    fontSize: FontSize.s13,
                                  ),
                                ),
                        ),
                        if (hasSelection)
                          GestureDetector(
                            onTap: () {
                              _partyNotifier.value = (
                                id: null,
                                name: null,
                                isVip: false,
                              );
                            },
                            child: Padding(
                              padding: EdgeInsets.all(AppPadding.p4.r),
                              child: Icon(
                                Icons.close_rounded,
                                color: ColorManager.textSecondary,
                                size: AppSize.s16.r,
                              ),
                            ),
                          )
                        else
                          SvgPicture.asset(
                            IconAssets.chevronDown,
                            width: AppSize.s16.r,
                            height: AppSize.s16.r,
                            colorFilter: const ColorFilter.mode(
                              ColorManager.textSecondary,
                              BlendMode.srcIn,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
    );
  }

  // ── Date and Payment Row ───────────────────────────────────────────────────
  Widget _buildDateAndPaymentRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // Date Field
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                AppStrings.txDetailsDateLabel,
                style: getBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s13,
                ),
              ),
              SizedBox(height: AppSize.s6.h),
              InkWell(
                onTap: _pickTransactionDate,
                borderRadius: BorderRadius.circular(AppRadius.r12.r),
                child: Container(
                  height: AppSize.s48.h,
                  padding: EdgeInsets.symmetric(horizontal: AppPadding.p10.w),
                  decoration: BoxDecoration(
                    color: ColorManager.surface,
                    borderRadius: BorderRadius.circular(AppRadius.r12.r),
                    border: Border.all(color: ColorManager.border),
                  ),
                  child: Row(
                    children: <Widget>[
                      SvgPicture.asset(
                        IconAssets.calendar,
                        width: AppSize.s16.r,
                        height: AppSize.s16.r,
                        colorFilter: const ColorFilter.mode(
                          ColorManager.secondary,
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(width: AppSize.s8.w),
                      Expanded(
                        child: ValueListenableBuilder<DateTime>(
                          valueListenable: _transactionDateNotifier,
                          builder:
                              (
                                BuildContext context,
                                DateTime transactionDate,
                                _,
                              ) {
                                return Text(
                                  formatArabicDate(transactionDate),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: getMediumStyle(
                                    color: ColorManager.textPrimary,
                                    fontSize: FontSize.s12,
                                  ),
                                );
                              },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(width: AppSize.s10.w),

        // Payment Method Toggle (Cash vs Credit)
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                AppStrings.txDetailsPaymentMethodLabel,
                style: getBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s13,
                ),
              ),
              SizedBox(height: AppSize.s6.h),
              Container(
                height: AppSize.s48.h,
                padding: EdgeInsets.all(AppPadding.p3.r),
                decoration: BoxDecoration(
                  color: ColorManager.surface,
                  borderRadius: BorderRadius.circular(AppRadius.r12.r),
                  border: Border.all(color: ColorManager.border),
                ),
                child: ValueListenableBuilder<bool>(
                  valueListenable: _isCashNotifier,
                  builder: (BuildContext context, bool isCash, _) {
                    return Row(
                      children: <Widget>[
                        // Cash
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _isCashNotifier.value = true,
                            child: AnimatedContainer(
                              duration: AppDuration.d150,
                              decoration: BoxDecoration(
                                color: isCash
                                    ? ColorManager.secondary
                                    : ColorManager.transparent,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r10.r,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                AppStrings.cash,
                                style: getBoldStyle(
                                  color: isCash
                                      ? ColorManager.white
                                      : ColorManager.textSecondary,
                                  fontSize: FontSize.s12,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Credit (آجل)
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _isCashNotifier.value = false,
                            child: AnimatedContainer(
                              duration: AppDuration.d150,
                              decoration: BoxDecoration(
                                color: !isCash
                                    ? ColorManager.secondary
                                    : ColorManager.transparent,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r10.r,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                AppStrings.credit,
                                style: getBoldStyle(
                                  color: !isCash
                                      ? ColorManager.white
                                      : ColorManager.textSecondary,
                                  fontSize: FontSize.s12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Installment Switch Card ────────────────────────────────────────────────
  Widget _buildInstallmentSwitchCard() {
    return ValueListenableBuilder<bool>(
      valueListenable: _isInstallmentNotifier,
      builder: (BuildContext context, bool isInstallment, Widget? headerChild) {
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppPadding.p14.w,
            vertical: AppPadding.p10.h,
          ),
          decoration: BoxDecoration(
            color: ColorManager.surface,
            borderRadius: BorderRadius.circular(AppRadius.r14.r),
            border: Border.all(
              color: isInstallment
                  ? ColorManager.secondary
                  : ColorManager.border,
              width: isInstallment ? 1.5 : 1.0,
            ),
          ),
          child: Row(
            children: <Widget>[
              headerChild!,
              Switch(
                value: isInstallment,
                activeThumbColor: ColorManager.secondary,
                onChanged: (bool val) {
                  _isInstallmentNotifier.value = val;
                  if (val && _isCashNotifier.value) {
                    _isCashNotifier.value = false;
                  }
                },
              ),
            ],
          ),
        );
      },
      child: Expanded(
        child: Row(
          children: <Widget>[
            Container(
              padding: EdgeInsets.all(AppPadding.p8.r),
              decoration: BoxDecoration(
                color: ColorManager.lightSecondary,
                borderRadius: BorderRadius.circular(AppRadius.r10.r),
              ),
              child: SvgPicture.asset(
                IconAssets.walletCards,
                width: AppSize.s18.r,
                height: AppSize.s18.r,
                colorFilter: const ColorFilter.mode(
                  ColorManager.secondary,
                  BlendMode.srcIn,
                ),
              ),
            ),
            SizedBox(width: AppSize.s10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    AppStrings.quickPurchaseViewText7,
                    style: getBoldStyle(
                      color: ColorManager.textPrimary,
                      fontSize: FontSize.s13,
                    ),
                  ),
                  Text(
                    AppStrings.quickPurchaseViewText8,
                    style: getRegularStyle(
                      color: ColorManager.textSecondary,
                      fontSize: FontSize.s11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Installment Configuration Section ──────────────────────────────────────
  Widget _buildInstallmentConfigSection() {
    return Container(
      padding: EdgeInsets.all(AppPadding.p14.r),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(color: ColorManager.secondary.withAlpha(80)),
      ),
      child: ValueListenableBuilder<String>(
        valueListenable: _installmentPlanModeNotifier,
        builder: (BuildContext context, String planMode, _) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Mode Tabs (Automatic vs Custom)
              Row(
                children: <Widget>[
                  Expanded(
                    child: GestureDetector(
                      onTap: () =>
                          _installmentPlanModeNotifier.value = "Automatic",
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: AppPadding.p8.h,
                        ),
                        decoration: BoxDecoration(
                          color: planMode == "Automatic"
                              ? ColorManager.lightSecondary
                              : ColorManager.surfaceVariant,
                          borderRadius: BorderRadius.circular(AppRadius.r10.r),
                          border: Border.all(
                            color: planMode == "Automatic"
                                ? ColorManager.secondary
                                : ColorManager.transparent,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          AppStrings.quickPurchaseViewText9,
                          style: getBoldStyle(
                            color: planMode == "Automatic"
                                ? ColorManager.darkSecondary
                                : ColorManager.textSecondary,
                            fontSize: FontSize.s12,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: AppSize.s8.w),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        _installmentPlanModeNotifier.value = "Custom";
                        _recalculateCustomInstallments(_amountNotifier.value);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: AppPadding.p8.h,
                        ),
                        decoration: BoxDecoration(
                          color: planMode == "Custom"
                              ? ColorManager.lightSecondary
                              : ColorManager.surfaceVariant,
                          borderRadius: BorderRadius.circular(AppRadius.r10.r),
                          border: Border.all(
                            color: planMode == "Custom"
                                ? ColorManager.secondary
                                : ColorManager.transparent,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          AppStrings.quickPurchaseViewText10,
                          style: getBoldStyle(
                            color: planMode == "Custom"
                                ? ColorManager.darkSecondary
                                : ColorManager.textSecondary,
                            fontSize: FontSize.s12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: AppSize.s14.h),

              if (planMode == "Automatic") ...<Widget>[
                // Count of Installments
                Text(
                  AppStrings.quickPurchaseViewText11,
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s12,
                  ),
                ),
                SizedBox(height: AppSize.s6.h),
                ValueListenableBuilder<int>(
                  valueListenable: _installmentCountNotifier,
                  builder: (BuildContext context, int installmentCount, _) {
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: <int>[2, 3, 4, 6, 12].map((int cnt) {
                          final bool isSel = installmentCount == cnt;
                          return Padding(
                            padding: EdgeInsets.only(left: AppPadding.p6.w),
                            child: ChoiceChip(
                              label: Text(
                                "$cnt أقساط",
                                style: getBoldStyle(
                                  color: isSel
                                      ? ColorManager.white
                                      : ColorManager.textSecondary,
                                  fontSize: FontSize.s11,
                                ),
                              ),
                              selected: isSel,
                              selectedColor: ColorManager.secondary,
                              backgroundColor: ColorManager.surfaceVariant,
                              showCheckmark: false,
                              onSelected: (_) =>
                                  _installmentCountNotifier.value = cnt,
                            ),
                          );
                        }).toList(),
                      ),
                    );
                  },
                ),

                SizedBox(height: AppSize.s12.h),

                // Frequency & First Date Row
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            AppStrings.quickPurchaseViewText12,
                            style: getBoldStyle(
                              color: ColorManager.textPrimary,
                              fontSize: FontSize.s12,
                            ),
                          ),
                          SizedBox(height: AppSize.s6.h),
                          DropdownButtonFormField<String>(
                            dropdownColor: ColorManager.white,
                            initialValue: _frequency,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: ColorManager.surfaceVariant,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: AppPadding.p10.w,
                                vertical: AppPadding.p8.h,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r10.r,
                                ),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            items: const <DropdownMenuItem<String>>[
                              DropdownMenuItem<String>(
                                value: "Weekly",
                                child: Text(
                                  AppStrings.quickPurchaseViewText13,
                                  style: TextStyle(color: ColorManager.black),
                                ),
                              ),
                              DropdownMenuItem<String>(
                                value: "Monthly",
                                child: Text(
                                  AppStrings.quickPurchaseViewText14,
                                  style: TextStyle(color: ColorManager.black),
                                ),
                              ),
                              DropdownMenuItem<String>(
                                value: "Yearly",
                                child: Text(
                                  AppStrings.quickPurchaseViewText15,
                                  style: TextStyle(color: ColorManager.black),
                                ),
                              ),
                            ],
                            onChanged: (String? val) {
                              if (val != null) _frequency = val;
                            },
                          ),
                        ],
                      ),
                    ),

                    SizedBox(width: AppSize.s10.w),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            AppStrings.quickPurchaseViewText16,
                            style: getBoldStyle(
                              color: ColorManager.textPrimary,
                              fontSize: FontSize.s12,
                            ),
                          ),
                          SizedBox(height: AppSize.s6.h),
                          InkWell(
                            onTap: _pickFirstInstallmentDate,
                            child: Container(
                              height: AppSize.s48.h,
                              padding: EdgeInsets.symmetric(
                                horizontal: AppPadding.p8.w,
                              ),
                              decoration: BoxDecoration(
                                color: ColorManager.surfaceVariant,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r10.r,
                                ),
                              ),
                              child: Row(
                                children: <Widget>[
                                  Icon(
                                    Icons.calendar_today_rounded,
                                    size: AppSize.s14.r,
                                    color: ColorManager.secondary,
                                  ),
                                  SizedBox(width: AppSize.s6.w),
                                  Expanded(
                                    child: ValueListenableBuilder<DateTime>(
                                      valueListenable:
                                          _firstInstallmentDateNotifier,
                                      builder:
                                          (
                                            BuildContext context,
                                            DateTime firstDate,
                                            _,
                                          ) {
                                            return Text(
                                              formatNumericDate(firstDate),
                                              style: getMediumStyle(
                                                color: ColorManager.textPrimary,
                                                fontSize: FontSize.s11,
                                              ),
                                            );
                                          },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                AnimatedBuilder(
                  animation: Listenable.merge(<Listenable>[
                    _amountNotifier,
                    _installmentCountNotifier,
                  ]),
                  builder: (BuildContext context, _) {
                    final double totalAmount = _amountNotifier.value;
                    if (totalAmount <= 0) return const SizedBox.shrink();
                    final int installmentCount =
                        _installmentCountNotifier.value;
                    return Padding(
                      padding: EdgeInsets.only(top: AppPadding.p12.h),
                      child: Container(
                        padding: EdgeInsets.all(AppPadding.p10.r),
                        decoration: BoxDecoration(
                          color: ColorManager.lightSecondary,
                          borderRadius: BorderRadius.circular(AppRadius.r10.r),
                        ),
                        child: Row(
                          children: <Widget>[
                            Icon(
                              Icons.info_outline_rounded,
                              color: ColorManager.darkSecondary,
                              size: AppSize.s16.r,
                            ),
                            SizedBox(width: AppSize.s8.w),
                            Expanded(
                              child: Text(
                                AppStrings.quickPurchaseViewText17(
                                  (totalAmount / installmentCount)
                                      .toStringAsFixed(1),
                                  AppConstants.defaultCurrency,
                                  installmentCount,
                                ),
                                style: getBoldStyle(
                                  color: ColorManager.darkSecondary,
                                  fontSize: FontSize.s11,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ] else ...<Widget>[
                // Custom Installments List
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      AppStrings.quickPurchaseViewText18,
                      style: getBoldStyle(
                        color: ColorManager.textPrimary,
                        fontSize: FontSize.s12,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {
                        final List<_PurchaseInstallmentEntry> current =
                            _customEntriesNotifier.value;
                        final int count = current.length + 1;
                        _customEntriesNotifier.value =
                            <_PurchaseInstallmentEntry>[
                              ...current,
                              _PurchaseInstallmentEntry(
                                amount: 0,
                                dueDate: DateTime.now().add(
                                  Duration(days: 30 * count),
                                ),
                              ),
                            ];
                        _refreshCustomSum();
                      },
                      icon: const Icon(Icons.add_rounded, size: AppSize.s16),
                      label: const Text(AppStrings.quickPurchaseViewText19),
                      style: TextButton.styleFrom(
                        foregroundColor: ColorManager.secondary,
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),

                ValueListenableBuilder<List<_PurchaseInstallmentEntry>>(
                  valueListenable: _customEntriesNotifier,
                  builder:
                      (
                        BuildContext context,
                        List<_PurchaseInstallmentEntry> entries,
                        _,
                      ) {
                        return Column(
                          children: entries.asMap().entries.map((
                            MapEntry<int, _PurchaseInstallmentEntry> entry,
                          ) {
                            final int idx = entry.key;
                            final _PurchaseInstallmentEntry item = entry.value;

                            return Container(
                              margin: EdgeInsets.only(bottom: AppMargin.m8.h),
                              padding: EdgeInsets.all(AppPadding.p8.r),
                              decoration: BoxDecoration(
                                color: ColorManager.surfaceVariant,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r10.r,
                                ),
                              ),
                              child: Row(
                                children: <Widget>[
                                  CircleAvatar(
                                    radius: AppRadius.r12.r,
                                    backgroundColor:
                                        ColorManager.lightSecondary,
                                    child: Text(
                                      "${idx + 1}",
                                      style: getBoldStyle(
                                        color: ColorManager.darkSecondary,
                                        fontSize: FontSize.s10,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: AppSize.s8.w),
                                  Expanded(
                                    flex: 4,
                                    child: TextField(
                                      style: getRegularStyle(
                                        color: ColorManager.black,
                                        fontSize: FontSize.s14,
                                      ),
                                      controller: item.amountController,
                                      keyboardType: TextInputType.number,
                                      decoration: InputDecoration(
                                        hintText: AppStrings
                                            .txDetailsInstallmentAmount,
                                        isDense: true,
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: AppPadding.p8.w,
                                          vertical: AppPadding.p8.h,
                                        ),
                                        filled: true,
                                        fillColor: ColorManager.surface,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            AppRadius.r8.r,
                                          ),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                      onChanged: (_) => _refreshCustomSum(),
                                    ),
                                  ),
                                  SizedBox(width: AppSize.s6.w),
                                  Expanded(
                                    flex: 4,
                                    child: InkWell(
                                      onTap: () async {
                                        final DateTime? picked =
                                            await showDatePicker(
                                              context: context,
                                              initialDate:
                                                  item.dueDateNotifier.value,
                                              firstDate: DateTime.now(),
                                              lastDate: DateTime(2035),
                                            );
                                        if (picked != null && mounted) {
                                          item.dueDateNotifier.value = picked;
                                        }
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: AppPadding.p6.w,
                                          vertical: AppPadding.p8.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: ColorManager.surface,
                                          borderRadius: BorderRadius.circular(
                                            AppRadius.r8.r,
                                          ),
                                        ),
                                        child: ValueListenableBuilder<DateTime>(
                                          valueListenable: item.dueDateNotifier,
                                          builder:
                                              (
                                                BuildContext context,
                                                DateTime dueDate,
                                                _,
                                              ) {
                                                return Text(
                                                  formatNumericDate(dueDate),
                                                  style: getMediumStyle(
                                                    color: ColorManager
                                                        .textPrimary,
                                                    fontSize: FontSize.s11,
                                                  ),
                                                );
                                              },
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (entries.length > 1)
                                    IconButton(
                                      icon: Icon(
                                        Icons.delete_outline_rounded,
                                        size: AppSize.s18.r,
                                        color: ColorManager.error,
                                      ),
                                      onPressed: () {
                                        final List<_PurchaseInstallmentEntry>
                                        next =
                                            List<_PurchaseInstallmentEntry>.of(
                                              entries,
                                            );
                                        final _PurchaseInstallmentEntry
                                        removed = next.removeAt(idx);
                                        removed.dispose();
                                        _customEntriesNotifier.value = next;
                                        _refreshCustomSum();
                                      },
                                    ),
                                ],
                              ),
                            );
                          }).toList(),
                        );
                      },
                ),

                SizedBox(height: AppSize.s6.h),
                AnimatedBuilder(
                  animation: Listenable.merge(<Listenable>[
                    _customSumNotifier,
                    _amountNotifier,
                  ]),
                  builder: (BuildContext context, _) {
                    final double sum = _customSumNotifier.value;
                    final double totalAmount = _amountNotifier.value;
                    final bool matches = (sum - totalAmount).abs() < 0.01;
                    return Container(
                      padding: EdgeInsets.all(AppPadding.p8.r),
                      decoration: BoxDecoration(
                        color: matches
                            ? ColorManager.successContainer
                            : ColorManager.errorContainer,
                        borderRadius: BorderRadius.circular(AppRadius.r8.r),
                      ),
                      child: Row(
                        children: <Widget>[
                          Icon(
                            matches
                                ? Icons.check_circle_rounded
                                : Icons.warning_rounded,
                            color: matches
                                ? ColorManager.success
                                : ColorManager.error,
                            size: AppSize.s16.r,
                          ),
                          SizedBox(width: AppSize.s6.w),
                          Expanded(
                            child: Text(
                              "مجموع الأقساط: $sum / إجمالي الفاتورة: $totalAmount",
                              style: getBoldStyle(
                                color: matches
                                    ? ColorManager.success
                                    : ColorManager.error,
                                fontSize: FontSize.s11,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  // ── Notes Field ────────────────────────────────────────────────────────────
  Widget _buildNotesField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          AppStrings.quickPurchaseViewText20,
          style: getBoldStyle(
            color: ColorManager.textPrimary,
            fontSize: FontSize.s13,
          ),
        ),
        SizedBox(height: AppSize.s6.h),
        TextField(
          controller: _noteController,
          style: getRegularStyle(
            color: ColorManager.black,
            fontSize: FontSize.s14,
          ),
          maxLines: 2,
          decoration: InputDecoration(
            hintText: AppStrings.quickPurchaseViewText21,
            hintStyle: getRegularStyle(
              color: ColorManager.textTertiary,
              fontSize: FontSize.s12,
            ),
            filled: true,
            fillColor: ColorManager.surface,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppPadding.p14.w,
              vertical: AppPadding.p12.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.r14.r),
              borderSide: const BorderSide(color: ColorManager.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.r14.r),
              borderSide: const BorderSide(color: ColorManager.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.r14.r),
              borderSide: const BorderSide(color: ColorManager.secondary),
            ),
          ),
        ),
      ],
    );
  }

  // ── Submit Button ──────────────────────────────────────────────────────────
  Widget _buildSubmitButton() {
    return BlocSelector<TransactionFormCubit, TransactionFormState, bool>(
      selector: (TransactionFormState state) => state.flowState is LoadingState,
      builder: (BuildContext context, bool isLoading) {
        return SizedBox(
          height: AppSize.s75.h,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: ColorManager.secondary,
              borderRadius: BorderRadius.circular(AppRadius.r14.r),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: ColorManager.secondary.withAlpha(50),
                  blurRadius: AppSize.s12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: isLoading ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.transparent,
                shadowColor: ColorManager.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.r14.r),
                ),
              ),
              child: isLoading
                  ? const SizedBox(
                      width: AppSize.s22,
                      height: AppSize.s22,
                      child: CircularProgressIndicator(
                        color: ColorManager.white,
                        strokeWidth: AppSize.s2_5,
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Center(
                          child: Text(
                            AppStrings.quickPurchaseViewText22,
                            style: getBoldStyle(
                              color: ColorManager.white,
                              fontSize: FontSize.s15,
                            ),
                          ),
                        ),
                        SizedBox(width: AppSize.s8.w),
                        Icon(
                          Icons.check_rounded,
                          color: ColorManager.white,
                          size: AppSize.s20.r,
                        ),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }
}
