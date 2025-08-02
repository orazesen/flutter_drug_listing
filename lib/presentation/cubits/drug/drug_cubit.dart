import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:helper_app/domain/repositories/i_drug_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:models/models.dart';

part 'drug_state.dart';
part 'drug_cubit.freezed.dart';

@injectable
class DrugCubit extends Cubit<DrugState> {
  DrugCubit(this._drugRepository) : super(const _Initial());

  final IDrugRepository _drugRepository;

  List<Drug> _drugs = [];

  Future<void> getDrugs(
    String locale, {
    bool isSync = false,
  }) async {
    try {
      emit(const _Loading());
      final drugs = await _drugRepository.getDrugs(isSync: isSync);
      _drugs = drugs;
      _drugs.sort(
        (a, b) => a.fields[locale]!.field1
            .toLowerCase()
            .compareTo(b.fields[locale]!.field1.toLowerCase()),
      );

      emit(_Succeeded(_drugs));
    } catch (_) {
      emit(const _Failed());
    }
  }

  Future<void> setDrugs({required List<Drug> drugs}) async {
    emit(const _Loading());
    try {
      final succeeded = await _drugRepository.setDrugs(drugs: drugs);
      if (succeeded) {
        emit(_Succeeded(drugs));
      } else {
        emit(const _Failed());
      }
    } catch (_) {
      emit(const _Failed());
    }
  }

  void filter(String keyword, String currentLocale) {
    final filteredDrug = _drugs
        .where((element) =>
            element.fields[currentLocale]!.field1
                .toLowerCase()
                .contains(keyword.toLowerCase()) ||
            element.fields[currentLocale]!.field2
                .toLowerCase()
                .contains(keyword.toLowerCase()))
        .toList();
    emit(const _Loading());
    emit(_Succeeded(filteredDrug));
  }
}
