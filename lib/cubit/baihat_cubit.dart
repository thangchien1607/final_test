import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:dio/dio.dart';
import '../api/baihat_api.dart';

part 'baihat_state.dart';
part 'baihat_cubit.freezed.dart';

class BaihatCubit extends Cubit<BaihatState> {
  final DSBaiHatService _api;
  final String playlistId = 'playlist_1781247229682_ee950c88-efaf-43e3-aa4c-efb93656733a';

  BaihatCubit({DSBaiHatService? api}) : _api = api ?? DSBaiHatService(Dio()), super(const BaihatState.initial());

  Future<void> fetchSongs() async {
    emit(const BaihatState.loading());
    try {
      final response = await _api.getDSBaiHat(playlistId, 5, null);
      emit(BaihatState.success(
        songs: response.data,
        hasNext: response.pagination?.hasNext ?? false,
        nextCursor: response.pagination?.nextCursor,
      ));
    } catch (e) {
      emit(BaihatState.error(e.toString()));
    }
  }

  Future<void> loadMore() async {
    final currentState = state;
    if (currentState is! _Success) return;
    if (currentState.isLoadingMore || !currentState.hasNext) return;

    emit(currentState.copyWith(isLoadingMore: true));

    try {
      final response = await _api.getDSBaiHat(playlistId, 5, currentState.nextCursor);

      emit(BaihatState.success(
        songs: [...currentState.songs, ...response.data],
        hasNext: response.pagination?.hasNext ?? false,
        nextCursor: response.pagination?.nextCursor,
        isLoadingMore: false,
      ));
    } catch (e) {
      emit(currentState.copyWith(isLoadingMore: false));
    }
  }
}
