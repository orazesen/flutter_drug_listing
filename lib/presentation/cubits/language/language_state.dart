part of 'language_cubit.dart';

@freezed
class LanguageState with _$LanguageState {
  const factory LanguageState.initial() = _Initial;
  const factory LanguageState.loading() = _Loading;
  const factory LanguageState.failed() = _Failed;
  const factory LanguageState.succeeded({required Locale locale}) = _Succeeded;
}
