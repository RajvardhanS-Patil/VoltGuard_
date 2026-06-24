/// Base failure type returned by repositories instead of thrown
/// exceptions. Kept hand-written (no freezed) at this bootstrap stage so
/// the project compiles with nothing more than `flutter pub get` — once
/// the model layer is generated (Implementation Architecture §10), these
/// can be migrated to sealed/freezed unions if the team prefers.
abstract class Failure {
  const Failure(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No network connection.']);
}

class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Authentication error.']);
}

class PermissionFailure extends Failure {
  const PermissionFailure([super.message = 'Not authorized for this action.']);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Requested resource not found.']);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'Something went wrong.']);
}
