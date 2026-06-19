import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:dio/dio.dart';
import '../api/baihat_api.dart';
import '../api/goiy_api.dart';

part 'goiy_state.dart';
part 'goiy_cubit.freezed.dart';

class GoiyCubit extends Cubit<GoiyState> {
  final DSGoiyService _api;
  final String playlistId = 'playlist_1781247229682_ee950c88-efaf-43e3-aa4c-efb93656733a';

  GoiyCubit({DSGoiyService? api}) : _api = api ?? DSGoiyService(Dio()), super(const GoiyState.initial());

  Future<void> fetchRandomSongs() async {
    emit(const GoiyState.loading());
    try {
      final response = await _api.getDSGoiy(playlistId);
      emit(GoiyState.success(response.data));
    } catch (e) {
      emit(GoiyState.error(e.toString()));
    }
  }
}
