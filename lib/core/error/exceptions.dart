class ServerException implements Exception {
  const ServerException([
    this.message = 'Unable to load data from the server.',
  ]);

  final String message;
}
