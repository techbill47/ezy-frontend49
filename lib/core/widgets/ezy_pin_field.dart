import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/ezy_colors.dart';

class EzyPinField extends StatefulWidget {
  const EzyPinField({
    required this.label,
    required this.controller,
    super.key,
    this.validator,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted,
  });

  final String label;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputAction textInputAction;
  final void Function(String)? onSubmitted;

  @override
  State<EzyPinField> createState() => _EzyPinFieldState();
}

class _EzyPinFieldState extends State<EzyPinField> {
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_refresh);
    _focusNode.addListener(_refresh);
  }

  @override
  void didUpdateWidget(covariant EzyPinField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_refresh);
      widget.controller.addListener(_refresh);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_refresh);
    _focusNode.removeListener(_refresh);
    _focusNode.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) => FormField<String>(
    initialValue: widget.controller.text,
    validator: widget.validator,
    builder: (field) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        SizedBox(
          height: 54,
          child: Stack(
            children: [
              Positioned.fill(
                child: TextField(
                  controller: widget.controller,
                  focusNode: _focusNode,
                  keyboardType: TextInputType.number,
                  obscureText: true,
                  maxLength: 4,
                  textInputAction: widget.textInputAction,
                  onChanged: field.didChange,
                  onSubmitted: widget.onSubmitted,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(4),
                  ],
                  style: const TextStyle(color: Colors.transparent),
                  cursorColor: Colors.transparent,
                  decoration: const InputDecoration(
                    counterText: '',
                    contentPadding: EdgeInsets.zero,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    filled: false,
                  ),
                ),
              ),
              Positioned.fill(
                child: IgnorePointer(
                  child: Row(
                    children: List.generate(4, (index) {
                      final filled = index < widget.controller.text.length;
                      return Expanded(
                        child: Container(
                          margin: EdgeInsets.only(right: index == 3 ? 0 : 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF142B40),
                            borderRadius: BorderRadius.circular(9),
                            border: Border.all(
                              color:
                                  _focusNode.hasFocus &&
                                      index == widget.controller.text.length
                                  ? EzyColors.neonGreen
                                  : const Color(0xFF1A344A),
                            ),
                          ),
                          child: Center(
                            child: filled
                                ? const Icon(
                                    Icons.circle,
                                    size: 9,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (field.hasError) ...[
          const SizedBox(height: 5),
          Text(
            field.errorText!,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: Theme.of(context).colorScheme.error),
          ),
        ],
      ],
    ),
  );
}
