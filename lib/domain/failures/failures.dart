import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

@freezed
class Failure with _$Failure {
  const factory Failure.noInternetConnection() = _NoInternetConnection;
  const factory Failure.unexpectedFailure() = _UnexpectedFailure;
  const factory Failure.loginFailure({String? failure}) = _LoginFailure;
  const factory Failure.providerSignInCancelledFailure() =
      _ProviderSignInCancelledFailure;
}
