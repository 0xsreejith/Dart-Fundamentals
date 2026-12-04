// Topic 7: Initializing `late final` Variables
//
// `late final` means:
//   1. You can set the value later.
//   2. You can ONLY set it ONCE. Setting it a second time causes an error!

void main() {
  final config = Config();

  config.apiKey = 'secret-123'; // 1st time: OK!
  print(config.apiKey);

  // If you uncomment this, it throws an error because it's already set:
  // config.apiKey = 'new-secret'; // LateInitializationError!
}

class Config {
  late final String apiKey;
}
