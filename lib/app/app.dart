import 'package:flutter/material.dart';
import 'package:flutter_3d_lab/app/providers/app_config_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class App extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider);
    return MaterialApp(
      title: config.appName,
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Flutter 3D Lab")),
        body: Center(child: Text('Environment: ${config.environment}')),
      ),
    );
  }
}
