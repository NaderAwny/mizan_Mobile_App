import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/domain/model/imported_payment_model/imported_payment_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/imported_payments/imported_payments_cubit/imported_payments_cubit.dart';
import 'package:mizan/presentation/imported_payments/imported_payments_cubit/imported_payments_state.dart';
import 'package:mizan/presentation/imported_payments/widgets/imported_payment_card.dart';
import 'package:mizan/presentation/imported_payments/widgets/payment_capture_permission_card.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class ImportedPaymentsView extends StatelessWidget {
  const ImportedPaymentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ImportedPaymentsCubit>.value(
      value: getIt<ImportedPaymentsCubit>()..getPending(),
      child: const _ImportedPaymentsScreen(),
    );
  }
}

class _ImportedPaymentsScreen extends StatelessWidget {
  const _ImportedPaymentsScreen();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ImportedPaymentsCubit, ImportedPaymentsState>(
      listenWhen: (ImportedPaymentsState prev, ImportedPaymentsState curr) =>
          prev.flowState != curr.flowState,
      listener: (BuildContext context, ImportedPaymentsState state) {
        FlowDialog.handle(context, state.flowState);
      },
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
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
                  border: Border.all(
                    color: ColorManager.border,
                    width: AppSize.s1,
                  ),
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: ColorManager.textPrimary,
                    size: AppSize.s16.r,
                  ),
                  onPressed: () => context.popOrGo(Routes.homeRoute),
                ),
              ),
            ),
            title: Column(
              children: <Widget>[
                Text(
                  AppStrings.importedPaymentsTitle,
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s16,
                  ),
                ),
                SizedBox(height: AppSize.s2.h),
                Text(
                  AppStrings.importedPaymentsSubtitle,
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s11,
                  ),
                ),
              ],
            ),
          ),
          body: BlocBuilder<ImportedPaymentsCubit, ImportedPaymentsState>(
            buildWhen:
                (ImportedPaymentsState prev, ImportedPaymentsState curr) =>
                    prev.flowState != curr.flowState ||
                    prev.data != curr.data ||
                    prev.processingIds != curr.processingIds ||
                    prev.listenerEnabled != curr.listenerEnabled,
            builder: (BuildContext context, ImportedPaymentsState state) {
              final List<ImportedPayment> items =
                  state.data ?? <ImportedPayment>[];
              final Widget content = RefreshIndicator(
                color: ColorManager.primary,
                backgroundColor: ColorManager.surface,
                onRefresh: () =>
                    context.read<ImportedPaymentsCubit>().getPending(
                      silent: true,
                    ),
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.r),
                  itemCount: items.length,
                  itemBuilder: (BuildContext context, int index) {
                    final ImportedPayment item = items[index];
                    return ImportedPaymentCard(
                      item: item,
                      isProcessing: state.processingIds.contains(item.id),
                    );
                  },
                ),
              );
              // كارت الصلاحية ظاهر دايماً، حتى والقائمة فاضية أو فيه خطأ،
              // عشان المستخدم يقدر يفعّل الالتقاط من هنا.
              return Column(
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppPadding.p16.r,
                      AppPadding.p16.r,
                      AppPadding.p16.r,
                      0,
                    ),
                    child: PaymentCapturePermissionCard(
                      listenerEnabled: state.listenerEnabled,
                    ),
                  ),
                  Expanded(
                    child:
                        state.flowState?.renderFullScreen(
                          context,
                          content: content,
                          onRetry: () => context
                              .read<ImportedPaymentsCubit>()
                              .getPending(),
                        ) ??
                        content,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
