import 'package:flutter/material.dart';

import '../../../core/theme/ezy_colors.dart';
import '../../../core/widgets/ezy_buttons.dart';
import '../../../core/widgets/ezy_text_field.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Registration form presentation. Reference lists and submit are mock-backed
/// until the public registration endpoints are connected.
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _matricule = TextEditingController();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _pin = TextEditingController();
  final _confirmPin = TextEditingController();
  var _page = 0;
  var _level = 'Year 1';

  @override
  void dispose() {
    _matricule.dispose();
    _name.dispose();
    _phone.dispose();
    _pin.dispose();
    _confirmPin.dispose();
    super.dispose();
  }

  void _continue(AppLocalizations l10n) {
    if (_page == 0) {
      setState(() => _page = 1);
      return;
    }
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.registrationNotConnected)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = _page == 0
        ? l10n.registrationSchoolTitle
        : l10n.registrationDetailsTitle;
    final subtitle = _page == 0
        ? l10n.registrationSchoolSubtitle
        : l10n.registrationDetailsSubtitle;

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () {
            if (_page == 1) {
              setState(() => _page = 0);
            } else {
              Navigator.of(context).maybePop();
            }
          },
        ),
        title: Text(
          _page == 0 ? l10n.registrationStep1 : l10n.registrationStep2,
          style: Theme.of(context).textTheme.labelSmall
              ?.copyWith(color: EzyColors.darkMutedText),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: List.generate(
                  3,
                  (i) => Expanded(
                    child: Container(
                      height: 3,
                      margin: EdgeInsets.only(right: i == 2 ? 0 : 5),
                      decoration: BoxDecoration(
                        color: i <= _page
                            ? EzyColors.neonGreen
                            : const Color(0xFF263C4F),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 26, 24, 28),
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: EzyColors.darkMutedText),
                    ),
                    const SizedBox(height: 24),
                    if (_page == 0) ...[
                      DropdownButtonFormField<String>(
                        initialValue: l10n.schoolSample,
                        decoration: InputDecoration(labelText: l10n.school),
                        dropdownColor: const Color(0xFF142B40),
                        items: [
                          DropdownMenuItem(
                            value: l10n.schoolSample,
                            child: Text(l10n.schoolSample),
                          ),
                        ],
                        onChanged: (_) {},
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        initialValue: l10n.departmentSample,
                        decoration: InputDecoration(labelText: l10n.department),
                        dropdownColor: const Color(0xFF142B40),
                        items: [
                          DropdownMenuItem(
                            value: l10n.departmentSample,
                            child: Text(l10n.departmentSample),
                          ),
                        ],
                        onChanged: (_) {},
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        initialValue: _level,
                        decoration: InputDecoration(labelText: l10n.level),
                        dropdownColor: const Color(0xFF142B40),
                        items: [
                          DropdownMenuItem(
                            value: 'Year 1',
                            child: Text(l10n.yearOne),
                          ),
                          DropdownMenuItem(
                            value: 'Year 2',
                            child: Text(l10n.yearTwo),
                          ),
                          DropdownMenuItem(
                            value: 'Year 3',
                            child: Text(l10n.yearThree),
                          ),
                          DropdownMenuItem(
                            value: 'Year 4',
                            child: Text(l10n.yearFour),
                          ),
                        ],
                        onChanged: (value) => setState(() => _level = value!),
                      ),
                    ] else ...[
                      EzyTextField(
                        label: l10n.matricule,
                        hint: l10n.matriculeHint,
                        controller: _matricule,
                        textCapitalization: TextCapitalization.characters,
                        textInputAction: TextInputAction.next,
                        validator: (value) =>
                            value == null ||
                                !RegExp(
                                  r'^UBa\d{2}[ECL]\d{4}$',
                                  caseSensitive: false,
                                ).hasMatch(value.trim())
                            ? l10n.matriculePatternHint
                            : null,
                      ),
                      const SizedBox(height: 14),
                      EzyTextField(
                        label: l10n.fullName,
                        hint: l10n.fullNameHint,
                        controller: _name,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        validator: (value) =>
                            value == null || value.trim().isEmpty
                            ? l10n.invalidName
                            : null,
                      ),
                      const SizedBox(height: 14),
                      EzyTextField(
                        label: l10n.phoneNumber,
                        hint: l10n.phoneNumberHint,
                        controller: _phone,
                        keyboardType: TextInputType.phone,
                        textInputAction: TextInputAction.next,
                        validator: (value) =>
                            value == null ||
                                !RegExp(r'^\+?[0-9 ]{9,15}$')
                                    .hasMatch(value.trim())
                            ? l10n.invalidPhone
                            : null,
                      ),
                      const SizedBox(height: 14),
                      EzyTextField(
                        label: l10n.pin,
                        hint: l10n.pinHint,
                        controller: _pin,
                        keyboardType: TextInputType.number,
                        obscureText: true,
                        maxLength: 4,
                        textInputAction: TextInputAction.next,
                        validator: (value) =>
                            value == null || !RegExp(r'^\d{4}$').hasMatch(value)
                            ? l10n.invalidPin
                            : null,
                      ),
                      const SizedBox(height: 14),
                      EzyTextField(
                        label: l10n.confirmPin,
                        hint: l10n.confirmPinHint,
                        controller: _confirmPin,
                        keyboardType: TextInputType.number,
                        obscureText: true,
                        maxLength: 4,
                        textInputAction: TextInputAction.done,
                        validator: (value) =>
                            value != _pin.text ? l10n.pinMismatch : null,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
              child: EzyPrimaryButton(
                label: _page == 0
                    ? l10n.registrationContinue
                    : l10n.createAccountAction,
                onPressed: () => _continue(l10n),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
