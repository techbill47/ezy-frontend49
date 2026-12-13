import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';

class EzyOfflineBanner extends StatelessWidget {
  const EzyOfflineBanner({required this.isOffline, super.key});

  final bool isOffline;

  @override
  Widget build(BuildContext context) {
    if (!isOffline) return const SizedBox.shrink();
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.errorContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            Icon(
              Icons.wifi_off_rounded,
              size: 18,
              color: colors.onErrorContainer,
            ),
            const SizedBox(width: 9),
            Text(
              AppLocalizations.of(context).offlineLabel,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: colors.onErrorContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
