enum Environment { dev, staging, prod }

class AppConfig {
  final Environment environment;
  final String baseUrl;
  final Duration connectTimeout;
  final Duration receiveTimeout;

  const AppConfig._({
    required this.environment,
    required this.baseUrl,
    required this.connectTimeout,
    required this.receiveTimeout,
  });

  static const dev = AppConfig._(
    environment: Environment.dev,
    baseUrl: 'http://localhost:3000',
    connectTimeout: Duration(seconds: 30),
    receiveTimeout: Duration(seconds: 30),
  );

  static const dev2 = AppConfig._(
    environment: Environment.dev,
    baseUrl: 'http://192.168.100.182:3000',
    connectTimeout: Duration(seconds: 30),
    receiveTimeout: Duration(seconds: 30),
  );

  static const staging = AppConfig._(
    environment: Environment.staging,
    baseUrl: 'https://staging.example.com',
    connectTimeout: Duration(seconds: 30),
    receiveTimeout: Duration(seconds: 30),
  );

  static const prod = AppConfig._(
    environment: Environment.prod,
    baseUrl: 'https://api.example.com',
    connectTimeout: Duration(seconds: 30),
    receiveTimeout: Duration(seconds: 30),
  );

  static AppConfig _current = dev2;

  static AppConfig get current => _current;

  static void initialize(Environment env) {
    switch (env) {
      case Environment.dev:
        _current = dev;
      case Environment.staging:
        _current = staging;
      case Environment.prod:
        _current = prod;
    }
  }

  bool get isDev => environment == Environment.dev;
  bool get isStaging => environment == Environment.staging;
  bool get isProd => environment == Environment.prod;
}
