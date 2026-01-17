import 'package:firebase_remote_config/firebase_remote_config.dart';

class RemoteConfigService {
  final FirebaseRemoteConfig _remoteConfig;

  RemoteConfigService(this._remoteConfig);

  Future<void> initialize({
    Map<String, dynamic>? defaults,
    Duration fetchTimeout = const Duration(minutes: 1),
    Duration minimumFetchInterval = const Duration(hours: 1),
  }) async {
    await _remoteConfig.setConfigSettings(RemoteConfigSettings(
      fetchTimeout: fetchTimeout,
      minimumFetchInterval: minimumFetchInterval,
    ));

    if (defaults != null) {
      await _remoteConfig.setDefaults(defaults);
    }

    await _remoteConfig.fetchAndActivate();
  }

  Future<bool> fetchAndActivate() async {
    return await _remoteConfig.fetchAndActivate();
  }

  Future<void> fetch() async {
    await _remoteConfig.fetch();
  }

  Future<bool> activate() async {
    return await _remoteConfig.activate();
  }

  String getString(String key) {
    return _remoteConfig.getString(key);
  }

  bool getBool(String key) {
    return _remoteConfig.getBool(key);
  }

  int getInt(String key) {
    return _remoteConfig.getInt(key);
  }

  double getDouble(String key) {
    return _remoteConfig.getDouble(key);
  }

  RemoteConfigValue getValue(String key) {
    return _remoteConfig.getValue(key);
  }

  Map<String, RemoteConfigValue> getAll() {
    return _remoteConfig.getAll();
  }

  Stream<RemoteConfigUpdate> get onConfigUpdated =>
      _remoteConfig.onConfigUpdated;

  DateTime get lastFetchTime => _remoteConfig.lastFetchTime;

  RemoteConfigFetchStatus get lastFetchStatus => _remoteConfig.lastFetchStatus;
}
