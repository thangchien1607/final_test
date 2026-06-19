part of 'topphat_cubit.dart';

@freezed
abstract class TopphatState with _$TopphatState {
  const factory TopphatState.initial() = _Initial;
  const factory TopphatState.loading() = _Loading;
  const factory TopphatState.success(List<Playlist> playlists) = _Success;
  const factory TopphatState.error(String message) = _Error;
}
