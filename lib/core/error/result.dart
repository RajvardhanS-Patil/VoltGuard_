import 'failure.dart';

/// Minimal Success/Failure union for repository return values.
/// Hand-rolled to avoid a codegen dependency at bootstrap time — swap for
/// `fpdart`'s `Either<Failure, T>` directly in repositories once the data
/// layer is built (the package is already in pubspec.yaml), or keep this
/// if the team prefers the smaller surface.
sealed class Result<T> {
  const Result();

  R fold<R>(
    R Function(Failure failure) onFailure,
    R Function(T value) onSuccess,
  ) {
    final self = this;
    if (self is Ok<T>) return onSuccess(self.value);
    if (self is Err<T>) return onFailure(self.failure);
    throw StateError('Unreachable');
  }

  bool get isSuccess => this is Ok<T>;
  bool get isFailure => this is Err<T>;
}

class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
}

class Err<T> extends Result<T> {
  const Err(this.failure);
  final Failure failure;
}
