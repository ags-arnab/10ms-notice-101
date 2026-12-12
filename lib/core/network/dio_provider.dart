import 'package:dio/dio.dart';
import 'package:notice_101/core/utils/api_endpoints.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';

@Riverpod(keepAlive: true)
HttpClientAdapter httpClientAdapter(Ref ref) => HttpClientAdapter();

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(BaseOptions(baseUrl: ApiEndpoints.baseUrl))
    ..httpClientAdapter = ref.watch(httpClientAdapterProvider);
  ref.onDispose(dio.close);
  return dio;
}
