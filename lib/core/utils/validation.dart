class ValidationResult<T> {
  const ValidationResult._({this.value, this.error});

  final T? value;
  final String? error;

  bool get isValid => error == null;

  static ValidationResult<T> success<T>(T value) => ValidationResult<T>._(value: value);
  static ValidationResult<T> failure<T>(String error) => ValidationResult<T>._(error: error);
}
