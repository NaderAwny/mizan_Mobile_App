import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/constants_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

enum _FlowDialogKind { loading, error, success }

/// Centralized manager for modal flow dialogs (loading, error, success).
///
/// Always invoked from [BlocListener] / [BlocConsumer.listener] — never inside
/// widget `build()` methods — so dialog lifecycles never depend on mutable flags
/// inside [FlowState] or rebuild counts.
abstract final class FlowDialog {
  static DialogRoute<void>? _activeRoute;
  static _FlowDialogKind? _activeKind;
  static int _generation = 0;

  /// Returns whether a [FlowDialog] route is currently active in the navigator.
  static bool get isShowing =>
      _activeRoute != null && _activeRoute!.isActive;

  /// Handles popup transitions and loading-dialog dismissal for a [FlowState].
  static void handle(
    BuildContext context,
    FlowState? flowState, {
    VoidCallback? onRetry,
    bool showLoading = true,
    bool showError = true,
    bool showSuccess = true,
  }) {
    if (!context.mounted) return;

    if (flowState is LoadingState) {
      if (flowState.stateRendererType == StateRendererType.popupLoadingState) {
        if (showLoading) {
          FlowDialog.showLoading(
            context,
            message: flowState.getMessage(),
            title: flowState.getTitle(),
          );
        }
      } else {
        dismissLoading(context);
      }
      return;
    }

    if (flowState is ErrorState) {
      if (flowState.stateRendererType == StateRendererType.popupErrorState) {
        if (showError) {
          FlowDialog.showError(
            context,
            message: flowState.getMessage(),
            title: flowState.getTitle(),
            onRetry: onRetry,
          );
        } else {
          dismissLoading(context);
        }
      } else {
        dismissLoading(context);
      }
      return;
    }

    if (flowState is SuccessState) {
      if (flowState.stateRendererType == StateRendererType.successScreenState) {
        if (showSuccess) {
          FlowDialog.showSuccess(
            context,
            message: flowState.getMessage(),
            title: flowState.getTitle(),
          );
        } else {
          dismissLoading(context);
        }
      } else {
        dismissLoading(context);
      }
      return;
    }

    // ContentState / EmptyState / null: dismiss any loading popup, while keeping
    // any active error/success dialog until the user acknowledges it.
    dismissLoading(context);
  }

  /// Shows a non-dismissible loading dialog, replacing any active [FlowDialog].
  static void showLoading(
    BuildContext context, {
    String message = AppStrings.loading,
    String title = AppConstants.empty,
  }) {
    _present(
      context,
      kind: _FlowDialogKind.loading,
      type: StateRendererType.popupLoadingState,
      message: message,
      title: title,
    );
  }

  /// Shows a modal error dialog, replacing any active [FlowDialog].
  static void showError(
    BuildContext context, {
    required String message,
    String title = AppConstants.empty,
    VoidCallback? onRetry,
  }) {
    _present(
      context,
      kind: _FlowDialogKind.error,
      type: StateRendererType.popupErrorState,
      message: message,
      title: title,
      onRetry: onRetry,
    );
  }

  /// Shows a modal success dialog, replacing any active [FlowDialog].
  static void showSuccess(
    BuildContext context, {
    required String message,
    String title = AppStrings.success,
  }) {
    _present(
      context,
      kind: _FlowDialogKind.success,
      type: StateRendererType.successScreenState,
      message: message,
      title: title,
    );
  }

  /// Dismisses only an active loading dialog.
  static void dismissLoading(BuildContext context) {
    if (_activeKind != _FlowDialogKind.loading && isShowing) {
      return;
    }
    dismiss(context);
  }

  /// Dismisses whichever [FlowDialog] route is currently active, if any.
  static void dismiss(BuildContext context) {
    _generation++;
    final DialogRoute<void>? route = _activeRoute;
    if (route == null || !route.isActive) {
      _activeRoute = null;
      _activeKind = null;
      return;
    }

    void closeRoute() {
      if (!route.isActive) {
        if (identical(_activeRoute, route)) {
          _activeRoute = null;
          _activeKind = null;
        }
        return;
      }
      final NavigatorState? navigator = route.navigator;
      if (navigator != null) {
        if (route.isCurrent) {
          navigator.pop();
        } else {
          navigator.removeRoute(route);
        }
      }
      if (identical(_activeRoute, route)) {
        _activeRoute = null;
        _activeKind = null;
      }
    }

    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) => closeRoute());
    } else {
      closeRoute();
    }
  }

  static void _present(
    BuildContext context, {
    required _FlowDialogKind kind,
    required StateRendererType type,
    required String message,
    required String title,
    VoidCallback? onRetry,
  }) {
    _generation++;
    final int expectedGen = _generation;

    void openRoute() {
      if (expectedGen != _generation || !context.mounted) return;

      final DialogRoute<void>? previousRoute = _activeRoute;
      if (previousRoute != null && previousRoute.isActive) {
        final NavigatorState? prevNav = previousRoute.navigator;
        if (prevNav != null) {
          if (previousRoute.isCurrent) {
            prevNav.pop();
          } else {
            prevNav.removeRoute(previousRoute);
          }
        }
      }

      final NavigatorState navigator = Navigator.of(
        context,
        rootNavigator: true,
      );
      late final DialogRoute<void> route;
      route = DialogRoute<void>(
        context: navigator.context,
        barrierDismissible: false,
        builder: (BuildContext _) {
          return PopScope(
            canPop: kind != _FlowDialogKind.loading,
            child: StateRenderer(
              stateRendererType: type,
              message: message,
              title: title,
              retryAction: onRetry,
            ),
          );
        },
      );

      _activeRoute = route;
      _activeKind = kind;
      route.popped.whenComplete(() {
        if (identical(_activeRoute, route)) {
          _activeRoute = null;
          _activeKind = null;
        }
      });

      navigator.push<void>(route);
    }

    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) => openRoute());
    } else {
      openRoute();
    }
  }
}
