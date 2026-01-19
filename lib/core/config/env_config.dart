class EnvConfig {
  final String appName;
  final String baseUrl;

  const EnvConfig._({
    required this.appName,
    required this.baseUrl,
  });

  static const EnvConfig _instance = EnvConfig._(
    appName: 'App',
    baseUrl: 'https://api.example.com',
  );

  static EnvConfig get instance => _instance;
}
