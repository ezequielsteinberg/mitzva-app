import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../core/networking/Client.dart';
import '../models/Photo.dart';
import 'package:retrofit/retrofit.dart';

part 'PhotoService.g.dart';

@RestApi()
abstract class PhotoService {
  factory PhotoService(Dio dio, {String baseUrl}) = _PhotoService;

  @GET('/photos')
  Future<List<Photo>> getPhotos();

  @GET('/photos/{id}')
  Future<Photo> getById(@Path("id") int id);
}

final photoService = Provider<PhotoService>(
  (ref) => PhotoService(
    ref.watch(httpClientProvider).dio,
  ),
);
