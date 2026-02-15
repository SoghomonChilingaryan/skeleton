/// Domain-friendly error type for repositories/usecases.
///
/// Keep it Flutter-free.
sealed class AppFailure {
  const AppFailure({
    required this.message,
    this.code,
    this.cause,
    this.stackTrace,
  });

  final String message;
  final String? code;
  final Object? cause;
  final StackTrace? stackTrace;
}

class NetworkFailure extends AppFailure {
  const NetworkFailure({
    required super.message,
    super.code,
    super.cause,
    super.stackTrace,
  });
}

class StorageFailure extends AppFailure {
  const StorageFailure({
    required super.message,
    super.code,
    super.cause,
    super.stackTrace,
  });
}

class UnauthorizedFailure extends AppFailure {
  const UnauthorizedFailure({
    required super.message,
    super.code,
    super.cause,
    super.stackTrace,
  });
}

class UnexpectedFailure extends AppFailure {
  const UnexpectedFailure({
    required super.message,
    super.code,
    super.cause,
    super.stackTrace,
  });
}

