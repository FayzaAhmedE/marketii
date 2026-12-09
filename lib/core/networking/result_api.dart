sealed class ResultApi<T> {
  const ResultApi();
}

final class Success<T> extends ResultApi<T> {
  final T data;

  const Success(this.data);
}

final class Error<T> extends ResultApi<T> {
  final String messageError;

  const Error(this.messageError);
}
