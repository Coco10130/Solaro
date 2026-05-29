import 'package:flutter/material.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/gender_bottom_sheet.dart';
import 'package:intl/intl.dart';

import '../../../../config/theme/app_text_styles.dart';

enum PersonalizationTextFormFieldType { text, date, time, gender }

class PersonalizationTextFormField extends StatefulWidget {
  final IconData suffixIcon;
  final IconData prefixIcon;
  final String hintText;
  final PersonalizationTextFormFieldType? type;
  final String? value;
  final ValueChanged<String>? onChanged;

  const PersonalizationTextFormField({
    super.key,
    required this.suffixIcon,
    required this.prefixIcon,
    required this.hintText,
    this.type = PersonalizationTextFormFieldType.text,
    this.value,
    this.onChanged,
  });

  @override
  State<PersonalizationTextFormField> createState() =>
      _PersonalizationTextFormFieldState();
}

class _PersonalizationTextFormFieldState
    extends State<PersonalizationTextFormField> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
    _focusNode = FocusNode()..addListener(() => setState(() {}));
  }

  @override
  void didUpdateWidget(PersonalizationTextFormField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value &&
        widget.value != _controller.text &&
        !_focusNode.hasFocus) {
      _controller.text = widget.value ?? '';
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _updateValue(String value) {
    if (widget.type == PersonalizationTextFormFieldType.gender) {
      _controller.text = value
          .split(' ')
          .map(
            (word) => word.isNotEmpty
                ? '${word[0].toUpperCase()}${word.substring(1)}'
                : word,
          )
          .join(' ');
    } else {
      _controller.text = value;
    }

    widget.onChanged?.call(value);
  }

  Future<void> _handleTap() async {
    if (widget.type == PersonalizationTextFormFieldType.date) {
      final date = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(1900),
        lastDate: DateTime(2100),
      );
      if (date != null) {
        final formattedDate = DateFormat('yyyy-MM-dd').format(date);
        _updateValue(formattedDate);
      }
    } else if (widget.type == PersonalizationTextFormFieldType.time) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );
      if (time != null) {
        final formattedTime = DateFormat(
          'HH:mm',
        ).format(DateTime(0, 0, 0, time.hour, time.minute));
        _updateValue(formattedTime);
      }
    } else if (widget.type == PersonalizationTextFormFieldType.gender) {
      final gender = await showModalBottomSheet<String>(
        context: context,
        backgroundColor: Theme.of(context).colorScheme.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) => GenderBottomSheet(controller: _controller),
      );
      if (gender != null) {
        _updateValue(gender);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFocused = _focusNode.hasFocus;
    final isReadOnly = widget.type != PersonalizationTextFormFieldType.text;

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 200),
      tween: Tween(begin: 0.0, end: isFocused ? 1.0 : 0.0),
      builder: (context, value, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.1 * value),
                blurRadius: 12 * value,
                offset: Offset(0, 4 * value),
                spreadRadius: value,
              ),
            ],
          ),
          child: _buildTextFormField(value, isReadOnly),
        );
      },
    );
  }

  Widget _buildTextFormField(double value, bool isReadOnly) {
    return TextFormField(
      controller: _controller,
      focusNode: _focusNode,
      readOnly: isReadOnly,
      onTap: isReadOnly ? _handleTap : null,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: AppTextStyles.bodySemiBold(
          context,
        ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
        filled: true,
        fillColor: Color.lerp(
          Theme.of(context).colorScheme.surface,
          Theme.of(context).cardColor,
          value,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 1.2,
          ),
        ),
        prefixIcon: Icon(
          widget.prefixIcon,
          color: Color.lerp(
            Theme.of(context).colorScheme.onTertiary,
            Theme.of(context).colorScheme.primary,
            value,
          ),
        ),
        suffixIcon: Icon(
          widget.suffixIcon,
          color: Color.lerp(
            Theme.of(context).colorScheme.onTertiary,
            Theme.of(context).colorScheme.primary,
            value,
          ),
          size: 16,
        ),
      ),
    );
  }
}
