import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/ezy_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EzyBootstrap());
}

class EzyBootstrap extends StatefulWidget {
  const EzyBootstrap({super.key});

  @override
  State<EzyBootstrap> createState() => _EzyBootstrapState();
}

class _EzyBootstrapState extends State<EzyBootstrap> {
  static const _welcomeCompleteKey = 'ezy.welcomeComplete';
  final _preferences = SharedPreferencesAsync();
  late Future<bool> _welcomeComplete;

  @override
  void initState() {
    super.initState();
    _welcomeComplete = _readWelcomeState();
  }

  Future<bool> _readWelcomeState() async =>
      await _preferences.getBool(_welcomeCompleteKey) ?? false;

  Future<void> _markWelcomeComplete() async {
    await _preferences.setBool(_welcomeCompleteKey, true);
  }

  void _retry() => setState(() => _welcomeComplete = _readWelcomeState());

  @override
  Widget build(BuildContext context) => EzyApp(
    welcomeState: _welcomeComplete,
    onWelcomeComplete: _markWelcomeComplete,
    onRetryBootstrap: _retry,
  );
}
