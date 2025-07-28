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
