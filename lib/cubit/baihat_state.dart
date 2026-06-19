part of 'baihat_cubit.dart';

@freezed
abstract class BaihatState with _$BaihatState {
  const factory BaihatState.initial() = _Initial;
  const factory BaihatState.loading() = _Loading;
  const factory BaihatState.success({
    required List<Song> songs,
    required bool hasNext,
    String? nextCursor,
    @Default(false) bool isLoadingMore,
  }) = _Success;
  const factory BaihatState.error(String message) = _Error;
}
