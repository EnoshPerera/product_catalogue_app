enum ProductDataMode { api, mock, empty, error }

abstract final class AppConfig {
  static const productDataMode = ProductDataMode.error;
}
