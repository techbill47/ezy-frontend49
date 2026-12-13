import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';

enum EzyStateKind { loading, error, empty }

class EzyStateView extends StatelessWidget {
  const EzyStateView({
    required this.kind,
    super.key,
    this.message,
    this.onRetry,
  });

  final EzyStateKind kind;
  final String? message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final (icon, title) = switch (kind) {
      EzyStateKind.loading => (Icons.hourglass_top_rounded, l10n.loadingTitle),
      EzyStateKind.error => (Icons.error_outline_rounded, l10n.errorTitle),
      EzyStateKind.empty => (Icons.inbox_outlined, l10n.emptyTitle),
    };
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 36, color: theme.colorScheme.primary),
            const SizedBox(height: 14),
            Text(title, style: theme.textTheme.titleMedium),
            if (message != null) ...[
              const SizedBox(height: 8),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
            ],
            if (kind == EzyStateKind.loading) ...[
              const SizedBox(height: 20),
              const SizedBox.square(
                dimension: 24,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              ),
            ],
            if (onRetry != null) ...[
              const SizedBox(height: 18),
              TextButton(onPressed: onRetry, child: Text(l10n.retry)),
            ],
          ],
        ),
      ),
    );
  }
}
