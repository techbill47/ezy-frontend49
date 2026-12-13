import 'package:flutter/material.dart';

import '../core/theme/ezy_theme.dart';
import '../core/widgets/ezy_logo.dart';
import '../core/widgets/ezy_state_view.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/onboarding/presentation/consent_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/onboarding/presentation/splash_screen.dart';
import '../l10n/generated/app_localizations.dart';

class EzyApp extends StatelessWidget {
  const EzyApp({
    required this.welcomeState,
    required this.onWelcomeComplete,
    required this.onRetryBootstrap,
    super.key,
  });

  final Future<bool> welcomeState;
  final Future<void> Function() onWelcomeComplete;
  final VoidCallback onRetryBootstrap;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'EZY',
    debugShowCheckedModeBanner: false,
    theme: EzyTheme.light(),
    darkTheme: EzyTheme.dark(),
    // The supplied mobile screen designs are dark; follow them consistently.
    themeMode: ThemeMode.dark,
    locale: const Locale('en'),
    supportedLocales: const [Locale('en')],
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    home: FutureBuilder<bool>(
      future: welcomeState,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _BootstrapError(onRetry: onRetryBootstrap);
        }
        if (!snapshot.hasData) return const _BootstrapLoading();
        if (snapshot.data!) return const LoginScreen();
        return SplashScreen(
          onFinished: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute<void>(
              builder: (_) => TekconSplashScreen(
                onFinished: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                    builder: (_) => OnboardingScreen(
                      onSignIn: _goToSignIn,
                      onGetStarted: _goToConsent,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    ),
  );

  Future<void> _goToSignIn(BuildContext context) async {
    await onWelcomeComplete();
    if (!context.mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
    );
  }

  Future<void> _goToConsent(BuildContext context) async {
    await onWelcomeComplete();
    if (!context.mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const ConsentScreen()),
    );
  }
}

class _BootstrapLoading extends StatelessWidget {
  const _BootstrapLoading();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const EzyLogo(size: 64),
            const SizedBox(height: 24),
            Text(l10n.appTitle, style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
      ),
    );
  }
}

class _BootstrapError extends StatelessWidget {
  const _BootstrapError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: EzyStateView(
        kind: EzyStateKind.error,
        message: AppLocalizations.of(context).bootstrapError,
        onRetry: onRetry,
      ),
    ),
  );
}
