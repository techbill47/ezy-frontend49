import 'package:flutter/material.dart';

import '../../../core/theme/ezy_colors.dart';
import '../../../core/widgets/ezy_buttons.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Optional post-registration photo step. Camera and upload are injected by
/// the account flow when those platform/API integrations are available.
class RegistrationPhotoScreen extends StatefulWidget {
  const RegistrationPhotoScreen({
    required this.onFinished,
    super.key,
    this.capturePhoto,
  });

  final Future<void> Function(bool photoAdded) onFinished;
  final Future<bool> Function()? capturePhoto;

  @override
  State<RegistrationPhotoScreen> createState() =>
      _RegistrationPhotoScreenState();
}

class _RegistrationPhotoScreenState extends State<RegistrationPhotoScreen> {
  var _capturing = false;

  Future<void> _takePhoto(AppLocalizations l10n) async {
    final capture = widget.capturePhoto;
    if (capture == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.cameraNotConnected)));
      return;
    }
    setState(() => _capturing = true);
    try {
      final captured = await capture();
      if (captured && mounted) await widget.onFinished(true);
    } finally {
      if (mounted) setState(() => _capturing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(leading: const BackButton()),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 14, 24, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.registrationStep3,
                textAlign: TextAlign.right,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: EzyColors.darkMutedText,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: List.generate(
                  3,
                  (i) => Expanded(
                    child: Container(
                      height: 3,
                      margin: EdgeInsets.only(right: i == 2 ? 0 : 5),
                      decoration: BoxDecoration(
                        color: EzyColors.neonGreen,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Text(
                l10n.facePhotoTitle,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                l10n.facePhotoSubtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: EzyColors.darkMutedText,
                ),
              ),
              const SizedBox(height: 26),
              Expanded(
                child: Center(
                  child: Container(
                    width: 218,
                    height: 218,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: EzyColors.neonGreen.withValues(alpha: .8),
                        width: 1.5,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                    ),
                    child: Center(
                      child: Container(
                        width: 166,
                        height: 166,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF122A3E),
                        ),
                        child: const Icon(
                          Icons.person_rounded,
                          size: 92,
                          color: Color(0xFF24415A),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Text(
                l10n.facePhotoGuidance,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: EzyColors.darkMutedText,
                ),
              ),
              const SizedBox(height: 18),
              EzyPrimaryButton(
                label: l10n.takePhoto,
                icon: Icons.photo_camera_outlined,
                isLoading: _capturing,
                onPressed: _capturing ? null : () => _takePhoto(l10n),
              ),
              const SizedBox(height: 7),
              TextButton(
                onPressed: () => widget.onFinished(false),
                child: Text(l10n.skipPhoto),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
