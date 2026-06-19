import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:json_annotation/json_annotation.dart';

part 'topphat_api.g.dart';

@RestApi(baseUrl: "https://us-central1-project-76a03092-ce94-4b17-94f.cloudfunctions.net/api/dev/v1")
abstract class TopPhatService {
  factory TopPhatService(Dio dio) => _TopPhatService(dio);
  
  @GET("/playlist-services/playlists/latest?limit=3&sort=desc")
  Future<PlaylistResponse> getTopPhat();  
}

@JsonSerializable(createFactory: false)
class PlaylistResponse {
  final List<Playlist> data;
  
  PlaylistResponse({required this.data});
  
  factory PlaylistResponse.fromJson(Map<String, dynamic> json) {
    final dataObj = json['data'] as Map<String, dynamic>?;
    return PlaylistResponse(
      data: dataObj != null && dataObj['items'] != null
          ? (dataObj['items'] as List).map((e) => Playlist.fromJson(e as Map<String, dynamic>)).toList()
          : [],
    );
  }
  
  Map<String, dynamic> toJson() => _$PlaylistResponseToJson(this);
}

@JsonSerializable()
class Playlist {
  final String? id;
  final String? title;
  final String? coverImage;
  final int? songCount;
  final String? createdAt;
  final String? url;

  Playlist({this.id, this.title, this.coverImage, this.songCount, this.createdAt, this.url});

  factory Playlist.fromJson(Map<String, dynamic> json) => _$PlaylistFromJson(json);
  Map<String, dynamic> toJson() => _$PlaylistToJson(this);
}
