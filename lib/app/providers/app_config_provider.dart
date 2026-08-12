import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppConfig {
  final String appName;
  final String environment;

  AppConfig({required this.appName, required this.environment});
}

final appConfigProvider = Provider<AppConfig>((ref) {
  return AppConfig(appName: "Flutter 3D Lab", environment: "development");
});
