import 'core/config/env_config.dart';
import 'main.dart';

Future<void> main() async {
  await bootstrap(Flavor.prod);
}
