part of 'drug_cubit.dart';

@freezed
class DrugState with _$DrugState {
  const factory DrugState.initial() = _Initial;
  const factory DrugState.loading() = _Loading;
  const factory DrugState.failed() = _Failed;
  const factory DrugState.succeeded(List<Drug> drugs) = _Succeeded;
}
