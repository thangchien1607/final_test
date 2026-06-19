part of 'goiy_cubit.dart';

@freezed
abstract class GoiyState with _$GoiyState {
  const factory GoiyState.initial() = _Initial;
  const factory GoiyState.loading() = _Loading;
  const factory GoiyState.success(List<Song> songs) = _Success;
  const factory GoiyState.error(String message) = _Error;
}
