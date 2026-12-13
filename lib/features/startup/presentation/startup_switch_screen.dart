import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/ezy_colors.dart';
import '../../../core/widgets/ezy_buttons.dart';
import '../../../features/onboarding/presentation/splash_screen.dart';
import '../../../l10n/generated/app_localizations.dart';

class StartupSequence extends StatefulWidget {
  const StartupSequence({required this.onFinished, super.key});

  final VoidCallback onFinished;

  @override
  State<StartupSequence> createState() => _StartupSequenceState();
}

class _StartupSequenceState extends State<StartupSequence> {
  bool _showLoader = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _showLoading() {
    setState(() => _showLoader = true);
    _timer = Timer(const Duration(milliseconds: 2200), () {
      if (mounted) widget.onFinished();
    });
  }

  @override
  Widget build(BuildContext context) => _showLoader
      ? _ZLoadingScreen(label: AppLocalizations.of(context).startupLoading)
      : TekconSplashScreen(onFinished: _showLoading);
}

class _ZLoadingScreen extends StatefulWidget {
  const _ZLoadingScreen({required this.label});

  final String label;

  @override
  State<_ZLoadingScreen> createState() => _ZLoadingScreenState();
}

class _ZLoadingScreenState extends State<_ZLoadingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF05090D),
      body: SafeArea(
        child: Center(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox.square(
                  dimension: 230,
                  child: CustomPaint(
                    painter: _ZLoaderPainter(_controller.value),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  '${widget.label}${List.filled((_controller.value * 4).floor() % 4, '.').join()}',
                  style: const TextStyle(
                    color: EzyColors.darkMutedText,
                    fontSize: 18,
                    letterSpacing: .3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ZLoaderPainter extends CustomPainter {
  const _ZLoaderPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    const scale = 1024.0;
    final factor = size.width / scale;
    final path = Path()
      ..moveTo(272, 262)
      ..lineTo(752, 262)
      ..lineTo(272, 762)
      ..lineTo(752, 762);
    final metric = path.computeMetrics().first;
    canvas.save();
    canvas.scale(factor);
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 96
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(path, paint);

    final dotRadius = 100.0;
    final neon = Paint()..color = EzyColors.neonGreen;
    canvas.drawCircle(const Offset(752, 762), dotRadius, neon);
    canvas.drawCircle(const Offset(272, 262), dotRadius, neon);

    final travel = Curves.easeInOutCubic.transform(
      (progress / .64).clamp(0.0, 1.0),
    );
    final runnerPosition = metric.getTangentForOffset(metric.length * travel);
    if (progress < .64 && runnerPosition != null) {
      canvas.drawCircle(runnerPosition.position, dotRadius, neon);
    }

    final pulse = (math.sin((progress - .62) * math.pi / .28).clamp(0.0, 1.0));
    if (pulse > 0) {
      final ripplePaint = Paint()
        ..color = EzyColors.neonGreen.withValues(alpha: (1 - pulse) * .7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14;
      canvas.drawCircle(
        const Offset(752, 762),
        dotRadius + 90 * pulse,
        ripplePaint,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ZLoaderPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class StartupSwitchScreen extends StatefulWidget {
  const StartupSwitchScreen({
    required this.firstRun,
    required this.onSignIn,
    required this.onGetStarted,
    required this.onReplay,
    super.key,
  });

  final bool firstRun;
  final Future<void> Function(BuildContext context) onSignIn;
  final Future<void> Function(BuildContext context) onGetStarted;
  final VoidCallback onReplay;

  @override
  State<StartupSwitchScreen> createState() => _StartupSwitchScreenState();
}

class _StartupSwitchScreenState extends State<StartupSwitchScreen> {
  bool _coordinatorView = false;
  bool _isSwitching = false;
  bool _switchTarget = false;
  Timer? _switchTimer;

  @override
  void dispose() {
    _switchTimer?.cancel();
    super.dispose();
  }

  void _switchView(bool coordinator) {
    _switchTimer?.cancel();
    setState(() {
      _isSwitching = true;
      _switchTarget = coordinator;
    });
    _switchTimer = Timer(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      setState(() {
        _coordinatorView = _switchTarget;
        _isSwitching = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isCoordinator = _coordinatorView;
    if (_isSwitching) {
      return _ZLoadingScreen(
        label: _switchTarget
            ? l10n.startupSwitchingToCoordinator
            : l10n.startupSwitchingToStudent,
      );
    }
    return Scaffold(
      backgroundColor: const Color(0xFF05090D),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'screens/ezy-icon-final-1024.png',
                    width: 76,
                    height: 76,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.startupPreview,
                    style: const TextStyle(
                      color: EzyColors.darkMutedText,
                      fontSize: 12,
                    ),
                  ),
                  _DashboardCard(coordinator: isCoordinator),
                  const SizedBox(height: 18),
                  EzyPrimaryButton(
                    label: isCoordinator
                        ? l10n.switchToStudent
                        : l10n.switchToCoordinator,
                    onPressed: () => _switchView(!isCoordinator),
                  ),
                  if (!isCoordinator) ...[
                    const SizedBox(height: 8),
                    OutlinedButton(
                      onPressed: () => ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(content: Text(l10n.startupSyncPreview)),
                        ),
                      style: _outlineStyle,
                      child: Text(l10n.startupSyncNow),
                    ),
                  ],
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: widget.onReplay,
                    style: _outlineStyle,
                    child: Text(l10n.startupReplay),
                  ),
                  const SizedBox(height: 18),
                  TextButton(
                    onPressed: () => widget.firstRun
                        ? widget.onGetStarted(context)
                        : widget.onSignIn(context),
                    child: Text(
                      widget.firstRun
                          ? l10n.startupGetStarted
                          : l10n.startupSignIn,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

ButtonStyle get _outlineStyle => OutlinedButton.styleFrom(
  foregroundColor: Colors.white,
  minimumSize: const Size.fromHeight(52),
  side: const BorderSide(color: Color(0xFF2B4257), width: 1.5),
  shape: const StadiumBorder(),
  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
);

class _DashboardCard extends StatelessWidget {
  const _DashboardCard({required this.coordinator});

  final bool coordinator;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 18),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF122B40),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: coordinator
                  ? const Color(0x24FFB547)
                  : const Color(0x1F00FF87),
              borderRadius: BorderRadius.circular(99),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              coordinator ? l10n.startupCoordinator : l10n.startupStudent,
              style: TextStyle(
                color: coordinator
                    ? const Color(0xFFFFB547)
                    : EzyColors.neonGreen,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            coordinator ? l10n.startupStartSession : l10n.startupCourseName,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            coordinator
                ? l10n.startupCoordinatorDashboard
                : l10n.startupCourseDetail,
            style: const TextStyle(
              color: EzyColors.darkMutedText,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
