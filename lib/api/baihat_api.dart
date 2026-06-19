import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:json_annotation/json_annotation.dart';

part 'baihat_api.g.dart';

@RestApi(baseUrl: "https://us-central1-project-76a03092-ce94-4b17-94f.cloudfunctions.net/api/dev/v1")
abstract class DSBaiHatService {
  factory DSBaiHatService(Dio dio) => _DSBaiHatService(dio);
  
  @GET("/playlist-services/playlists/{playlistId}/songs")
  Future<SongResponse> getDSBaiHat(@Path("playlistId") String playlistId, @Query("limit") int limit, @Query("cursor") String? cursor);
}

@JsonSerializable()
class Pagination {
  final int? limit;
  final bool? hasNext;
  final String? nextCursor;
  final int? currentCount;

  Pagination({this.limit, this.hasNext, this.nextCursor, this.currentCount});

  factory Pagination.fromJson(Map<String, dynamic> json) => _$PaginationFromJson(json);
  Map<String, dynamic> toJson() => _$PaginationToJson(this);
}

@JsonSerializable(createFactory: false)
class SongResponse {
  final List<Song> data;
  final Pagination? pagination;

  SongResponse({required this.data, this.pagination});

  factory SongResponse.fromJson(Map<String, dynamic> json) {
    final dataObj = json['data'] as Map<String, dynamic>?;
    return SongResponse(
      data: dataObj != null && dataObj['items'] != null
          ? (dataObj['items'] as List).map((e) => Song.fromJson(e as Map<String, dynamic>)).toList()
          : [],
      pagination: dataObj != null && dataObj['pagination'] != null
          ? Pagination.fromJson(dataObj['pagination'] as Map<String, dynamic>)
          : null,
    );
  }
  
  Map<String, dynamic> toJson() => _$SongResponseToJson(this);
}

@JsonSerializable()
class Song {
  final String? id;
  final String? title;
  final List<String>? artists;
  final String? duration;
  final String? coverImage;
  final int? index;
  final String? audioUrl;
  final String? uploader;
  final String? createdAt;
  final String? playlistId;

  Song({
    this.id,
    this.title,
    this.artists,
    this.duration,
    this.coverImage,
    this.index,
    this.audioUrl,
    this.uploader,
    this.createdAt,
    this.playlistId,
  });

  factory Song.fromJson(Map<String, dynamic> json) => _$SongFromJson(json);
  Map<String, dynamic> toJson() => _$SongToJson(this);
}
