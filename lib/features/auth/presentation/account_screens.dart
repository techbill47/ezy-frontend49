import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/theme/ezy_colors.dart';
import '../../../core/widgets/ezy_buttons.dart';
import '../../../core/widgets/ezy_pin_field.dart';
import '../../../core/widgets/ezy_text_field.dart';
import '../../../l10n/generated/app_localizations.dart';

/// A3 DEVICE_NOT_ALLOWED response. The account must be released by its
/// coordinator before it can be used on this phone.
class DeviceNotAllowedScreen extends StatelessWidget {
  const DeviceNotAllowedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(leading: const BackButton()),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              const Icon(
                Icons.phonelink_lock_rounded,
                size: 42,
                color: EzyColors.neonGreen,
              ),
              const SizedBox(height: 18),
              Text(
                l10n.deviceNotAllowedTitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.deviceNotAllowedBody,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: EzyColors.darkMutedText),
              ),
              const Spacer(),
              EzySecondaryButton(
                label: l10n.backToLogin,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A9 account lock state. The caller supplies the server-provided retry time.
class AccountLockedScreen extends StatefulWidget {
  const AccountLockedScreen({required this.retryAfter, super.key});

  final Duration retryAfter;

  @override
  State<AccountLockedScreen> createState() => _AccountLockedScreenState();
}

class _AccountLockedScreenState extends State<AccountLockedScreen> {
  Timer? _timer;
  late int _secondsLeft;

  @override
  void initState() {
    super.initState();
    _secondsLeft = widget.retryAfter.inSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        _secondsLeft = (_secondsLeft - 1).clamp(0, 1 << 31).toInt();
        if (_secondsLeft == 0) timer.cancel();
      });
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
    final minutes = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsLeft % 60).toString().padLeft(2, '0');
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              const Icon(Icons.lock_rounded, size: 42, color: Colors.amber),
              const SizedBox(height: 18),
              Text(
                l10n.accountLockedTitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 9),
              Text(
                l10n.accountLockedBody,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: EzyColors.darkMutedText),
              ),
              const SizedBox(height: 25),
              Text(l10n.retryIn, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(
                '$minutes:$seconds',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: EzyColors.neonGreen,
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const Spacer(),
              EzySecondaryButton(
                label: l10n.backToLogin,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A9 PIN reset screen, shown after the backend has issued a temporary PIN.
class SetNewPinScreen extends StatefulWidget {
  const SetNewPinScreen({required this.onSave, super.key});

  final Future<void> Function(String temporaryPin, String newPin) onSave;

  @override
  State<SetNewPinScreen> createState() => _SetNewPinScreenState();
}

class _SetNewPinScreenState extends State<SetNewPinScreen> {
  final _formKey = GlobalKey<FormState>();
  final _temporaryPin = TextEditingController();
  final _newPin = TextEditingController();
  final _confirmPin = TextEditingController();
  var _saving = false;

  @override
  void dispose() {
    _temporaryPin.dispose();
    _newPin.dispose();
    _confirmPin.dispose();
    super.dispose();
  }

  Future<void> _save(AppLocalizations l10n) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);
    try {
      await widget.onSave(_temporaryPin.text, _newPin.text);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(leading: const BackButton()),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
            children: [
              Text(
                l10n.setNewPinTitle,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              EzyTextField(
                label: l10n.temporaryPin,
                controller: _temporaryPin,
                obscureText: true,
                keyboardType: TextInputType.number,
                maxLength: 4,
                validator: _pinValidator(l10n),
              ),
              const SizedBox(height: 17),
              EzyPinField(
                label: l10n.newPin,
                controller: _newPin,
                validator: _pinValidator(l10n),
              ),
              const SizedBox(height: 17),
              EzyPinField(
                label: l10n.confirmPin,
                controller: _confirmPin,
                textInputAction: TextInputAction.done,
                validator: (value) =>
                    value != _newPin.text ? l10n.pinMismatch : null,
              ),
              const SizedBox(height: 28),
              EzyPrimaryButton(
                label: l10n.savePin,
                isLoading: _saving,
                onPressed: _saving ? null : () => _save(l10n),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? Function(String?) _pinValidator(AppLocalizations l10n) =>
      (value) => value == null || !RegExp(r'^\d{4}$').hasMatch(value)
      ? l10n.invalidPin
      : null;
}

/// A8 report form. A report is sent only through the supplied API callback.
class ThisIsNotMeScreen extends StatefulWidget {
  const ThisIsNotMeScreen({
    required this.schoolId,
    required this.matricule,
    required this.onReport,
    super.key,
  });

  final String schoolId;
  final String matricule;
  final Future<void> Function(
    String schoolId,
    String matricule,
    String name,
    String phone,
    String? message,
  )
  onReport;

  @override
  State<ThisIsNotMeScreen> createState() => _ThisIsNotMeScreenState();
}

class _ThisIsNotMeScreenState extends State<ThisIsNotMeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _message = TextEditingController();
  var _sending = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _report(AppLocalizations l10n) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _sending = true);
    try {
      await widget.onReport(
        widget.schoolId,
        widget.matricule,
        _name.text.trim(),
        _phone.text.trim(),
        _message.text.trim().isEmpty ? null : _message.text.trim(),
      );
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(leading: const BackButton()),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                color: Colors.amber,
                size: 34,
              ),
              const SizedBox(height: 14),
              Text(
                l10n.thisIsNotMeTitle,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.thisIsNotMeBody,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: EzyColors.darkMutedText),
              ),
              const SizedBox(height: 22),
              _ReadOnlyField(label: l10n.matricule, value: widget.matricule),
              const SizedBox(height: 14),
              EzyTextField(
                label: l10n.fullName,
                controller: _name,
                validator: (value) => value == null || value.trim().isEmpty
                    ? l10n.invalidName
                    : null,
              ),
              const SizedBox(height: 14),
              EzyTextField(
                label: l10n.phoneNumber,
                controller: _phone,
                keyboardType: TextInputType.phone,
                validator: (value) =>
                    value == null ||
                        !RegExp(r'^\+?[0-9 ]{9,15}$').hasMatch(value.trim())
                    ? l10n.invalidPhone
                    : null,
              ),
              const SizedBox(height: 14),
              EzyTextField(label: l10n.reportMessage, controller: _message),
              const SizedBox(height: 22),
              EzyPrimaryButton(
                label: l10n.reportThis,
                isLoading: _sending,
                onPressed: _sending ? null : () => _report(l10n),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReadOnlyField extends StatelessWidget {
  const _ReadOnlyField({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => TextFormField(
    initialValue: value,
    readOnly: true,
    decoration: InputDecoration(labelText: label),
  );
}
