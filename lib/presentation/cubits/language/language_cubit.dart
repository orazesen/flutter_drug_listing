import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:helper_app/domain/repositories/i_language_repository.dart';
import 'package:injectable/injectable.dart';

part 'language_state.dart';
part 'language_cubit.freezed.dart';

@injectable
class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit(this._languageRepository) : super(const _Initial()) {
    getLocale();
  }

  final ILanguageRepository _languageRepository;

  void getLocale() {
    final locale = _languageRepository.getLocale();

    emit(_Succeeded(locale: Locale(locale)));
  }

  Future<void> changeLocale(String locale) async {
    emit(const _Loading());
    await _languageRepository.setLocale(locale);
    emit(_Succeeded(locale: Locale(locale)));
  }
}
