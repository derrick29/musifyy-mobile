sealed class AppFailure implements Exception {
  const AppFailure(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => message;
}

final class ConfigurationFailure extends AppFailure {
  const ConfigurationFailure(super.message, [super.cause]);
}

final class NetworkFailure extends AppFailure {
  const NetworkFailure(super.message, [super.cause]);
}

final class TimeoutFailure extends AppFailure {
  const TimeoutFailure(super.message, [super.cause]);
}

final class ParsingFailure extends AppFailure {
  const ParsingFailure(super.message, [super.cause]);
}

final class StorageFailure extends AppFailure {
  const StorageFailure(super.message, [super.cause]);
}

final class PermissionFailure extends AppFailure {
  const PermissionFailure(super.message, [super.cause]);
}

String readableError(Object error) => switch (error) {
  AppFailure failure => failure.message,
  _ => 'Something went wrong. Please try again.',
};
