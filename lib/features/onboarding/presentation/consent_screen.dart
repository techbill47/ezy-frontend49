import 'package:flutter/material.dart';

import '../../../core/theme/ezy_colors.dart';
import '../../../core/widgets/ezy_buttons.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'registration_screen.dart';

class ConsentScreen extends StatelessWidget {
  const ConsentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final items = [
      (l10n.privacyPointName, l10n.privacyPointNameDetail),
      (l10n.privacyPointPhone, l10n.privacyPointPhoneDetail),
      (l10n.privacyPointPhoto, l10n.privacyPointPhotoDetail),
      (l10n.privacyPointAttendance, l10n.privacyPointAttendanceDetail),
    ];

    return Scaffold(
      appBar: AppBar(leading: const BackButton()),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 6, 24, 28),
          children: [
            Text(
              l10n.consentTitle,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              l10n.consentBody,
              style: theme.textTheme.bodySmall?.copyWith(
                color: EzyColors.darkMutedText,
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    for (final (title, detail) in items)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 3),
                              child: Icon(
                                Icons.circle,
                                size: 7,
                                color: EzyColors.neonGreen,
                              ),
                            ),
                            const SizedBox(width: 11),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    title,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    detail,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: EzyColors.darkMutedText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 13),
            Center(
              child: TextButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.privacyPolicyUnavailable)),
                ),
                child: Text(
                  l10n.privacyPolicyLink,
                  style: const TextStyle(
                    color: EzyColors.neonGreen,
                    decoration: TextDecoration.underline,
                    decorationColor: EzyColors.neonGreen,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            EzyPrimaryButton(
              label: l10n.agreeAndCreateAccount,
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const RegistrationScreen(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
