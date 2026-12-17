import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mizan/domain/model/imported_payment_model/imported_payment_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';

part 'imported_payments_state.freezed.dart';

@freezed
abstract class ImportedPaymentsState with _$ImportedPaymentsState {
  const factory ImportedPaymentsState({
    FlowState? flowState,
    List<ImportedPayment>? data,
    @Default(false) bool listenerEnabled,
    @Default(<String>{}) Set<String> processingIds,
  }) = _ImportedPaymentsState;
}
