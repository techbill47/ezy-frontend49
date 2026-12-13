import 'package:flutter/material.dart';

import '../../../core/theme/ezy_colors.dart';
import '../../../core/widgets/ezy_buttons.dart';
import '../../../core/widgets/ezy_logo.dart';
import '../../../core/widgets/ezy_pin_field.dart';
import '../../../core/widgets/ezy_text_field.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../onboarding/presentation/consent_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _matriculeController = TextEditingController();
  final _pinController = TextEditingController();

  @override
  void dispose() {
    _matriculeController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  void _submit(AppLocalizations l10n) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.loginNotConnected)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 26, 24, 22),
              children: [
                Row(
                  children: [
                    const EzyLogo(size: 31),
                    const SizedBox(width: 10),
                    Text(
                      l10n.appTitle,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Text(
                  l10n.welcomeBack,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  l10n.loginSubtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: EzyColors.darkMutedText,
                  ),
                ),
                const SizedBox(height: 22),
                Form(
                  key: _formKey,
                  child: AutofillGroup(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        EzyTextField(
                          label: l10n.matricule,
                          hint: l10n.matriculeHint,
                          controller: _matriculeController,
                          textCapitalization: TextCapitalization.characters,
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.next,
                          validator: (value) =>
                              value == null || value.trim().isEmpty
                              ? l10n.invalidMatricule
                              : null,
                        ),
                        const SizedBox(height: 16),
                        EzyPinField(
                          label: l10n.pin,
                          controller: _pinController,
                          textInputAction: TextInputAction.done,
                          validator: (value) =>
                              value == null ||
                                  !RegExp(r'^\d{4}$').hasMatch(value)
                              ? l10n.invalidPin
                              : null,
                          onSubmitted: (_) => _submit(l10n),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          l10n.forgotPin,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: EzyColors.darkMutedText,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(11),
                          decoration: BoxDecoration(
                            color: const Color(0xFF132B40),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.info_outline_rounded,
                                color: EzyColors.darkMutedText,
                                size: 17,
                              ),
                              const SizedBox(width: 9),
                              Expanded(
                                child: Text(
                                  l10n.loginNeedsInternet,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: EzyColors.darkMutedText,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        EzyPrimaryButton(
                          label: l10n.loginButton,
                          onPressed: () => _submit(l10n),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(l10n.noAccount, style: theme.textTheme.bodySmall),
                    TextButton(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ConsentScreen(),
                        ),
                      ),
                      child: Text(l10n.createAccount),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
