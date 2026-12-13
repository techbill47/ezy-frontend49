import 'package:flutter/material.dart';

import '../../../core/theme/ezy_colors.dart';
import '../../../core/widgets/ezy_buttons.dart';
import '../../../l10n/generated/app_localizations.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    required this.onSignIn,
    required this.onGetStarted,
    super.key,
  });

  final Future<void> Function(BuildContext context) onSignIn;
  final Future<void> Function(BuildContext context) onGetStarted;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pages = [
      _OnboardingPage(
        icon: Icons.check_rounded,
        title: l10n.onboardingTitleOne,
        body: l10n.onboardingBodyOne,
      ),
      _OnboardingPage(
        icon: Icons.menu_book_rounded,
        title: l10n.onboardingTitleTwo,
        body: l10n.onboardingBodyTwo,
      ),
      _OnboardingPage(
        icon: Icons.fingerprint_rounded,
        title: l10n.onboardingTitleThree,
        body: l10n.onboardingBodyThree,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: SizedBox(
                  height: 40,
                  child: _page < pages.length - 1
                      ? TextButton(
                          onPressed: () => _controller.animateToPage(
                            pages.length - 1,
                            duration: const Duration(milliseconds: 240),
                            curve: Curves.easeOut,
                          ),
                          child: Text(l10n.skip),
                        )
                      : null,
                ),
              ),
              Expanded(
                child: PageView(
                  controller: _controller,
                  onPageChanged: (value) => setState(() => _page = value),
                  children: pages,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  pages.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: index == _page ? 20 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: index == _page
                          ? EzyColors.neonGreen
                          : const Color(0xFF31475A),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              EzyPrimaryButton(
                label: _page == pages.length - 1 ? l10n.getStarted : l10n.next,
                onPressed: () {
                  if (_page < pages.length - 1) {
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 240),
                      curve: Curves.easeOut,
                    );
                  } else {
                    widget.onGetStarted(context);
                  }
                },
              ),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () => widget.onSignIn(context),
                child: Text(l10n.signIn),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 232,
                height: 232,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF0D2133),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 166,
                      height: 166,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFF19364D)),
                      ),
                    ),
                    Container(
                      width: 116,
                      height: 116,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF132B40),
                      ),
                      child: Icon(icon, color: EzyColors.neonGreen, size: 58),
                    ),
                    for (final offset in const [
                      Offset(0, -92),
                      Offset(84, -22),
                      Offset(52, 76),
                      Offset(-52, 76),
                      Offset(-84, -22),
                    ])
                      Transform.translate(
                        offset: offset,
                        child: const DecoratedBox(
                          decoration: BoxDecoration(
                            color: EzyColors.neonGreen,
                            shape: BoxShape.circle,
                          ),
                          child: SizedBox(width: 8, height: 8),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 38),
              Text(
                title,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 350),
                child: Text(
                  body,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: EzyColors.darkMutedText,
                    height: 1.45,
                  ),
                ),
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}
