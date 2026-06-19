import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:dio/dio.dart';
import '../api/topphat_api.dart';

part 'topphat_state.dart';
part 'topphat_cubit.freezed.dart';

class TopphatCubit extends Cubit<TopphatState> {
  final TopPhatService _api;

  TopphatCubit({TopPhatService? api}) : _api = api ?? TopPhatService(Dio()), super(const TopphatState.initial());

  Future<void> fetchLatestPlaylists() async {
    emit(const TopphatState.loading());
    try {
      final response = await _api.getTopPhat();
      emit(TopphatState.success(response.data));
    } catch (e) {
      emit(TopphatState.error(e.toString()));
    }
  }
}
