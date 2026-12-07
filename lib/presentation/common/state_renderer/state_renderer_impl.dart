import 'package:flutter/material.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/resources/constants_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

export 'package:mizan/presentation/common/state_renderer/flow_dialog.dart';

/// Base immutable representation of UI flow states across screens and Cubits.
@immutable
sealed class FlowState {
  const FlowState();

  StateRendererType getStateRendererType();
  String getMessage();
}

/// Loading state (popup dialog or full-screen overlay).
@immutable
final class LoadingState extends FlowState {
  final StateRendererType stateRendererType;
  final String? message;
  final String? title;

  const LoadingState({
    required this.stateRendererType,
    this.message = AppStrings.loading,
    this.title,
  });

  @override
  String getMessage() => message ?? AppStrings.loading;

  String getTitle() => title ?? AppConstants.empty;

  @override
  StateRendererType getStateRendererType() => stateRendererType;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoadingState &&
          runtimeType == other.runtimeType &&
          stateRendererType == other.stateRendererType &&
          getMessage() == other.getMessage() &&
          getTitle() == other.getTitle();

  @override
  int get hashCode =>
      Object.hash(runtimeType, stateRendererType, getMessage(), getTitle());
}

/// Error state (popup dialog or full-screen retry view).
@immutable
final class ErrorState extends FlowState {
  final StateRendererType stateRendererType;
  final String message;
  final String? title;

  const ErrorState(this.stateRendererType, this.message, {this.title});

  @override
  String getMessage() => message;

  String getTitle() => title ?? AppConstants.empty;

  @override
  StateRendererType getStateRendererType() => stateRendererType;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ErrorState &&
          runtimeType == other.runtimeType &&
          stateRendererType == other.stateRendererType &&
          message == other.message &&
          getTitle() == other.getTitle();

  @override
  int get hashCode =>
      Object.hash(runtimeType, stateRendererType, message, getTitle());
}

/// Success state (popup dialog or confirmation view).
@immutable
final class SuccessState extends FlowState {
  final StateRendererType stateRendererType;
  final String message;
  final String? title;

  const SuccessState(this.stateRendererType, this.message, {this.title});

  @override
  String getMessage() => message;

  String getTitle() => title ?? AppStrings.success;

  @override
  StateRendererType getStateRendererType() => stateRendererType;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SuccessState &&
          runtimeType == other.runtimeType &&
          stateRendererType == other.stateRendererType &&
          message == other.message &&
          getTitle() == other.getTitle();

  @override
  int get hashCode =>
      Object.hash(runtimeType, stateRendererType, message, getTitle());
}

/// Normal content display state.
@immutable
final class ContentState extends FlowState {
  const ContentState();

  @override
  String getMessage() => AppConstants.empty;

  @override
  StateRendererType getStateRendererType() =>
      StateRendererType.contentScreenState;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentState && runtimeType == other.runtimeType);

  @override
  int get hashCode => runtimeType.hashCode;
}

/// Full-screen empty state.
@immutable
final class EmptyState extends FlowState {
  final String message;

  const EmptyState(this.message);

  @override
  String getMessage() => message;

  @override
  StateRendererType getStateRendererType() =>
      StateRendererType.fullScreenEmptyState;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EmptyState &&
          runtimeType == other.runtimeType &&
          message == other.message;

  @override
  int get hashCode => Object.hash(runtimeType, message);
}

extension FlowStateExtension on FlowState {
  /// Renders full-screen flow states inline without triggering dialog side effects.
  ///
  /// Popup flow states return [content] unchanged; show and dismiss modal
  /// dialogs via `FlowDialog` inside `BlocListener` or `BlocConsumer.listener`.
  Widget renderFullScreen(
    BuildContext context, {
    required Widget content,
    required VoidCallback onRetry,
  }) {
    return switch (this) {
      LoadingState(
        :final StateRendererType stateRendererType,
      ) when stateRendererType != StateRendererType.popupLoadingState =>
        StateRenderer(
          stateRendererType: stateRendererType,
          message: getMessage(),
          title: (this as LoadingState).getTitle(),
          retryAction: onRetry,
        ),
      ErrorState(
        :final StateRendererType stateRendererType,
      ) when stateRendererType != StateRendererType.popupErrorState =>
        StateRenderer(
          stateRendererType: stateRendererType,
          message: getMessage(),
          title: (this as ErrorState).getTitle(),
          retryAction: onRetry,
        ),
      EmptyState() => StateRenderer(
        stateRendererType: getStateRendererType(),
        message: getMessage(),
        retryAction: () {},
      ),
      _ => content,
    };
  }
}
