import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'baihat_api.dart';

part 'goiy_api.g.dart';

@RestApi(baseUrl: "https://us-central1-project-76a03092-ce94-4b17-94f.cloudfunctions.net/api/dev/v1")
abstract class DSGoiyService {
  factory DSGoiyService(Dio dio) => _DSGoiyService(dio);
  
  @GET("/playlist-services/playlists/{playlistId}/songs/random?limit=4")
  Future<SongResponse> getDSGoiy(@Path("playlistId") String playlistId);    
}
