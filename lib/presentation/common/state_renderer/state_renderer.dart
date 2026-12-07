import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

enum StateRendererType {
  // popup states (Dialog)
  popupLoadingState,
  popupErrorState,
  // full screen states (full screen)
  fullScreenLoadingState,
  fullScreenErrorState,
  fullScreenEmptyState,
  successScreenState,
  // General state
  contentScreenState,
}

class StateRenderer extends StatelessWidget {
  final StateRendererType stateRendererType;
  final String message;
  final String title;
  final VoidCallback? retryAction;

  const StateRenderer({
    super.key,
    required this.stateRendererType,
    this.message = AppStrings.loading,
    this.title = "",
    required this.retryAction,
  });

  @override
  Widget build(BuildContext context) {
    return _getStateWidget(context);
  }

  Widget _getStateWidget(BuildContext context) {
    switch (stateRendererType) {
      case StateRendererType.popupLoadingState:
        return _getPopupDialog(context, <Widget>[
          _getAnimatedImage(JsonAssets.loading),
          _getTitle(title.isNotEmpty ? title : AppStrings.stateRendererText1),
          if (message.isNotEmpty &&
              message != AppStrings.loading &&
              message != title)
            _getMessage(message),
          const SizedBox(height: AppSize.s12),
        ]);

      case StateRendererType.popupErrorState:
        return _getPopupDialog(context, <Widget>[
          _getAnimatedImage(JsonAssets.error),
          _getTitle(
            title.isNotEmpty ? title : AppStrings.stateRendererText2,
            color: ColorManager.error,
          ),
          _getMessage(message.isNotEmpty ? message : AppStrings.defaultError),
          _getRetryButton(AppStrings.ok, context),
        ]);

      case StateRendererType.fullScreenLoadingState:
        return _getItemsColumn(<Widget>[
          _getAnimatedImage(JsonAssets.loading),
          _getTitle(title.isNotEmpty ? title : AppStrings.loading),
          if (message.isNotEmpty && message != AppStrings.loading)
            _getMessage(message),
        ]);

      case StateRendererType.fullScreenErrorState:
        return _getItemsColumn(<Widget>[
          _getAnimatedImage(JsonAssets.error),
          _getTitle(
            title.isNotEmpty ? title : AppStrings.stateRendererText3,
            color: ColorManager.error,
          ),
          _getMessage(message.isNotEmpty ? message : AppStrings.defaultError),
          _getRetryButton(AppStrings.tryAgain, context),
        ]);

      case StateRendererType.fullScreenEmptyState:
        return _getItemsColumn(<Widget>[
          _getAnimatedImage(JsonAssets.empty),
          _getMessage(message.isNotEmpty ? message : AppStrings.stateRendererText4),
        ]);

      case StateRendererType.successScreenState:
        return _getPopupDialog(context, <Widget>[
          _getAnimatedImage(JsonAssets.success),
          _getTitle(
            title.isNotEmpty ? title : AppStrings.success,
            color: ColorManager.brandGreen,
          ),
          if (message.isNotEmpty) _getMessage(message),
          _getRetryButton(AppStrings.ok, context),
        ]);

      case StateRendererType.contentScreenState:
        return const SizedBox.shrink();
    }
  }

  // popup dialog with rounded styling & shadow
  Widget _getPopupDialog(BuildContext context, List<Widget> children) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSize.s18),
      ),
      elevation: AppSize.s4,
      backgroundColor: ColorManager.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: AppPadding.p24),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppPadding.p20,
          vertical: AppPadding.p24,
        ),
        decoration: BoxDecoration(
          color: ColorManager.white,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(AppSize.s18),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: ColorManager.black.withValues(alpha: 0.12),
              blurRadius: AppSize.s20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: _getDialogContent(context, children),
      ),
    );
  }

  Widget _getDialogContent(BuildContext context, List<Widget> children) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: children,
      ),
    );
  }

  Widget _getItemsColumn(List<Widget> children) {
    return Material(
      color: ColorManager.background,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppPadding.p24),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - (AppPadding.p24 * 2),
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: children,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _getAnimatedImage(String animationPath) {
    return SizedBox(
      width: AppSize.s110,
      height: AppSize.s110,
      child: Lottie.asset(
        animationPath,
        fit: BoxFit.contain,
        errorBuilder:
            (BuildContext context, Object error, StackTrace? stackTrace) =>
                Icon(
                  stateRendererType == StateRendererType.popupErrorState ||
                          stateRendererType ==
                              StateRendererType.fullScreenErrorState
                      ? Icons.error_outline_rounded
                      : Icons.hourglass_top_rounded,
                  size: AppSize.s60,
                  color:
                      stateRendererType ==
                              StateRendererType.popupErrorState ||
                          stateRendererType ==
                              StateRendererType.fullScreenErrorState
                      ? ColorManager.error
                      : ColorManager.primary,
                ),
      ),
    );
  }

  Widget _getTitle(String titleText, {Color? color}) {
    if (titleText.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(
        top: AppPadding.p12,
        left: AppPadding.p12,
        right: AppPadding.p12,
        bottom: AppPadding.p4,
      ),
      child: Text(
        titleText,
        textAlign: TextAlign.center,
        style: getBoldStyle(
          color: color ?? ColorManager.textPrimary,
          fontSize: AppSize.s18,
        ),
      ),
    );
  }

  Widget _getMessage(String messageText) {
    if (messageText.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p16,
        vertical: AppPadding.p6,
      ),
      child: Text(
        messageText,
        textAlign: TextAlign.center,
        style: getRegularStyle(
          color: ColorManager.textSecondary,
          fontSize: AppSize.s14,
        ),
      ),
    );
  }

  Widget _getRetryButton(String buttonText, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppPadding.p20,
        left: AppPadding.p8,
        right: AppPadding.p8,
      ),
      child: SizedBox(
        width: double.infinity,
        height: AppSize.s60,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorManager.primary,
            foregroundColor: ColorManager.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSize.s12),
            ),
          ),
          onPressed: () {
            if (stateRendererType == StateRendererType.fullScreenErrorState) {
              retryAction?.call();
            } else {
              Navigator.of(context).pop();
            }
          },
          child: Center(
            child: Text(
              buttonText,
              style: getBoldStyle(
                color: ColorManager.white,
                fontSize: AppSize.s16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
