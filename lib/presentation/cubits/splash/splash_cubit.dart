import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:helper_app/domain/repositories/i_drug_repository.dart';
import 'package:injectable/injectable.dart';

part 'splash_state.dart';
part 'splash_cubit.freezed.dart';

@injectable
class SplashCubit extends Cubit<SplashState> {
  SplashCubit(this._drugRepository) : super(const _Initial());

  final IDrugRepository _drugRepository;

  Future<void> checkDatabase() async {
    emit(const _Loading());
    await Future.delayed(
      const Duration(seconds: 1),
      () {
        final isReady = _drugRepository.checkDatabase();
        if (!isReady) {
          checkDatabase();
          return;
        }
      },
    );
    await syncDatabase();
    emit(const _Succeeded());
  }

  Future<void> syncDatabase() async {
    try {
      await _drugRepository.getDrugs(isSync: true);
      log('Sync succeeded!');
    } catch (e) {
      log('Sync failed!');
    }
  }
}
