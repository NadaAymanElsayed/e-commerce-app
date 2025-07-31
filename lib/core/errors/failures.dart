abstract class Failure {
  final String message;
  final Exception? exception;
  final StackTrace? stackTrace;

  Failure(this.message, {this.exception, this.stackTrace});

  @override
  String toString() => 'Failure(message: $message, exception: $exception)';
}

class ServerFailure extends Failure {
  ServerFailure(super.message);
}

class LocationFailure extends Failure {
  LocationFailure(super.message, {super.exception, super.stackTrace});
}

class LocationServiceDisabledFailure extends Failure {
  LocationServiceDisabledFailure(super.message, {super.exception, super.stackTrace});
}

class PermissionDeniedFailure extends Failure {
  PermissionDeniedFailure(super.message, {super.exception, super.stackTrace});
}

class PermissionFailure extends Failure {
  PermissionFailure(super.message, {super.exception, super.stackTrace});
}

class GeocodingFailure extends Failure {
  GeocodingFailure(super.message, {super.exception, super.stackTrace});
}

class NoAddressFoundFailure extends Failure {
  NoAddressFoundFailure(super.message, {super.exception, super.stackTrace});
}

class PlacesFailure extends Failure {
  PlacesFailure(super.message, {super.exception, super.stackTrace});
}

class NoPlacesFoundFailure extends Failure {
  NoPlacesFoundFailure(super.message, {super.exception, super.stackTrace});
}
