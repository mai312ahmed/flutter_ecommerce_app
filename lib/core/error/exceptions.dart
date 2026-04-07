class AppException implements Exception {
  final String message;
  final int? statusCode;

  AppException({required this.message, this.statusCode});

  @override
  String toString() => message;
}

class ServerException extends AppException {
  ServerException({super.message = 'errors.server_error', super.statusCode});
}

class NetworkException extends AppException {
  NetworkException({super.message = 'errors.network_error'});
}

class CacheException extends AppException {
  CacheException({super.message = 'errors.cache_error'});
}

class AuthException extends AppException {
  AuthException({super.message = 'errors.auth_error', super.statusCode});
}

class ValidationException extends AppException {
  ValidationException({super.message = 'errors.validation_error'});
}

class OutOfStockException extends AppException {
  final String productId;
  OutOfStockException({
    required super.message,
    required this.productId,
    super.statusCode,
  });
}
