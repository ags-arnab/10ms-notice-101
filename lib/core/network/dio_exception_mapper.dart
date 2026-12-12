import 'package:dio/dio.dart';
import 'package:notice_101/core/error/app_failure.dart';

extension DioExceptionMapper on DioException {
  AppFailure toFailure() => switch (type) {
    .connectionError ||
    .connectionTimeout ||
    .sendTimeout ||
    .receiveTimeout => const NetworkFailure(),
    .badResponse => const ServerFailure(),
    .badCertificate ||
    .cancel ||
    .transformTimeout ||
    .unknown => const UnknownFailure(),
  };
}
