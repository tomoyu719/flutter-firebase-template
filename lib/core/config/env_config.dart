enum Flavor { dev, stg, prod }

class EnvConfig {
  final Flavor flavor;
  final String appName;
  final String baseUrl;

  const EnvConfig._({
    required this.flavor,
    required this.appName,
    required this.baseUrl,
  });

  static EnvConfig? _instance;

  static EnvConfig get instance {
    if (_instance == null) {
      throw Exception('EnvConfig not initialized. Call EnvConfig.initialize() first.');
    }
    return _instance!;
  }

  static void initialize(Flavor flavor) {
    _instance = switch (flavor) {
      Flavor.dev => const EnvConfig._(
          flavor: Flavor.dev,
          appName: 'App (Dev)',
          baseUrl: 'https://dev-api.example.com',
        ),
      Flavor.stg => const EnvConfig._(
          flavor: Flavor.stg,
          appName: 'App (Stg)',
          baseUrl: 'https://stg-api.example.com',
        ),
      Flavor.prod => const EnvConfig._(
          flavor: Flavor.prod,
          appName: 'App',
          baseUrl: 'https://api.example.com',
        ),
    };
  }

  bool get isDev => flavor == Flavor.dev;
  bool get isStg => flavor == Flavor.stg;
  bool get isProd => flavor == Flavor.prod;
}
