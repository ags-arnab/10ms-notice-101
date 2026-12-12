sealed class AppFailure implements Exception {
  const AppFailure();
}

final class NetworkFailure extends AppFailure {
  const NetworkFailure();
}

final class ServerFailure extends AppFailure {
  const ServerFailure();
}

final class UnknownFailure extends AppFailure {
  const UnknownFailure();
}
