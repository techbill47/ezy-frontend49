import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/theme/ezy_colors.dart';
import '../../../core/widgets/ezy_logo.dart';
import '../../../l10n/generated/app_localizations.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({required this.onFinished, super.key});

  final VoidCallback onFinished;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1100), () {
      if (mounted) widget.onFinished();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: EzyColors.navy,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const EzyLogo(size: 96),
              const SizedBox(height: 22),
              Text(
                l10n.appTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 30,
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                l10n.splashTagline,
                style: const TextStyle(
                  color: EzyColors.darkMutedText,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 48),
              Text(
                l10n.brandByTekcon,
                style: const TextStyle(
                  color: EzyColors.neonGreen,
                  fontWeight: FontWeight.w700,
                  fontSize: 10,
                  letterSpacing: 2.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The separate Tekcon brand card shown once during first-run onboarding.
class TekconSplashScreen extends StatefulWidget {
  const TekconSplashScreen({required this.onFinished, super.key});

  final VoidCallback onFinished;

  @override
  State<TekconSplashScreen> createState() => _TekconSplashScreenState();
}

class _TekconSplashScreenState extends State<TekconSplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1500), () {
      if (mounted) widget.onFinished();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wordmark = AppLocalizations.of(context).tekconWordmark;
    final splitAt = wordmark.length >= 3 ? 3 : wordmark.length;
    return Scaffold(
      backgroundColor: const Color(0xFF05090D),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: wordmark.substring(0, splitAt),
                    style: TextStyle(color: Colors.white.withValues(alpha: .9)),
                  ),
                  TextSpan(
                    text: wordmark.substring(splitAt),
                    style: const TextStyle(color: EzyColors.neonGreen),
                  ),
                ],
              ),
              style: const TextStyle(
                fontSize: 54,
                fontWeight: FontWeight.w600,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 18),
            Container(
              width: 64,
              height: 6,
              decoration: BoxDecoration(
                color: EzyColors.neonGreen,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
