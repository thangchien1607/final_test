// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'baihat_api.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Pagination _$PaginationFromJson(Map<String, dynamic> json) => Pagination(
  limit: (json['limit'] as num?)?.toInt(),
  hasNext: json['hasNext'] as bool?,
  nextCursor: json['nextCursor'] as String?,
  currentCount: (json['currentCount'] as num?)?.toInt(),
);

Map<String, dynamic> _$PaginationToJson(Pagination instance) =>
    <String, dynamic>{
      'limit': instance.limit,
      'hasNext': instance.hasNext,
      'nextCursor': instance.nextCursor,
      'currentCount': instance.currentCount,
    };

Map<String, dynamic> _$SongResponseToJson(SongResponse instance) =>
    <String, dynamic>{'data': instance.data, 'pagination': instance.pagination};

Song _$SongFromJson(Map<String, dynamic> json) => Song(
  id: json['id'] as String?,
  title: json['title'] as String?,
  artists: (json['artists'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  duration: json['duration'] as String?,
  coverImage: json['coverImage'] as String?,
  index: (json['index'] as num?)?.toInt(),
  audioUrl: json['audioUrl'] as String?,
  uploader: json['uploader'] as String?,
  createdAt: json['createdAt'] as String?,
  playlistId: json['playlistId'] as String?,
);

Map<String, dynamic> _$SongToJson(Song instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'artists': instance.artists,
  'duration': instance.duration,
  'coverImage': instance.coverImage,
  'index': instance.index,
  'audioUrl': instance.audioUrl,
  'uploader': instance.uploader,
  'createdAt': instance.createdAt,
  'playlistId': instance.playlistId,
};

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _DSBaiHatService implements DSBaiHatService {
  _DSBaiHatService(this._dio, {this.baseUrl, this.errorLogger}) {
    baseUrl ??=
        'https://us-central1-project-76a03092-ce94-4b17-94f.cloudfunctions.net/api/dev/v1';
  }

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<SongResponse> getDSBaiHat(
    String playlistId,
    int limit,
    String? cursor,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'limit': limit,
      r'cursor': cursor,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<SongResponse>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/playlist-services/playlists/${playlistId}/songs',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late SongResponse _value;
    try {
      _value = SongResponse.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(String dioBaseUrl, String? baseUrl) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}

// dart format on
