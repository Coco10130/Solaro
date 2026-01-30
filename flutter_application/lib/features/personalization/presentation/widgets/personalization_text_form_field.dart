import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';

enum PersonalizationTextFormFieldType { text, date, time, gender }

class PersonalizationTextFormField extends StatefulWidget {
  final IconData suffixIcon;
  final IconData prefixIcon;
  final String hintText;
  final PersonalizationTextFormFieldType? type;

  const PersonalizationTextFormField({
    super.key,
    required this.suffixIcon,
    required this.prefixIcon,
    required this.hintText,
    this.type = PersonalizationTextFormFieldType.text,
  });

  @override
  State<PersonalizationTextFormField> createState() =>
      _PersonalizationTextFormFieldState();
}

class _PersonalizationTextFormFieldState
    extends State<PersonalizationTextFormField> {
  late final FocusNode _focusNode;
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode()
      ..addListener(() {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  bool get _isFocused => _focusNode.hasFocus;

  Future<void> _pickDate(BuildContext context) async {
    FocusScope.of(context).unfocus();

    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      _controller.text = "${date.month}/${date.day}/${date.year}";
    }
  }

  Future<void> _pickTime(BuildContext context) async {
    FocusScope.of(context).unfocus();

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      _controller.text = time.format(context);
    }
  }

  Future<void> _pickGender(BuildContext context) async {
    FocusScope.of(context).unfocus();

    final gender = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.secondaryBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Select Gender', style: AppTextStyles.captionBold),
            const SizedBox(height: 16),
            _buildGenderOption(context, 'Male'),
            _buildGenderOption(context, 'Female'),
            _buildGenderOption(context, 'Non-binary'),
            _buildGenderOption(context, 'Prefer not to say'),
          ],
        ),
      ),
    );

    if (gender != null) {
      _controller.text = gender;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      tween: Tween<double>(begin: 0.0, end: _isFocused ? 1.0 : 0.0),
      builder: (context, value, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.1 * value),
                blurRadius: 12 * value,
                offset: Offset(0, 4 * value),
                spreadRadius: value,
              ),
            ],
          ),
          child: GestureDetector(
            onTap: () async {
              if (widget.type == PersonalizationTextFormFieldType.date) {
                await _pickDate(context);
              } else if (widget.type == PersonalizationTextFormFieldType.time) {
                await _pickTime(context);
              } else if (widget.type ==
                  PersonalizationTextFormFieldType.gender) {
                await _pickGender(context);
              } else {
                _focusNode.requestFocus();
              }
            },
            child: AbsorbPointer(
              absorbing: widget.type != PersonalizationTextFormFieldType.text,
              child: _buildTextFormField(value),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTextFormField(double value) {
    return TextFormField(
      controller: _controller,
      focusNode: _focusNode,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: AppTextStyles.bodySemiBold.copyWith(
          color: AppColors.textTertiary,
        ),
        filled: true,
        fillColor: Color.lerp(
          AppColors.secondaryBackground,
          AppColors.card,
          value,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.primary, width: 1.2),
        ),
        prefixIcon: Icon(
          widget.prefixIcon,
          color: Color.lerp(AppColors.textTertiary, AppColors.primary, value),
        ),
        suffixIcon: Icon(
          widget.suffixIcon,
          color: Color.lerp(AppColors.textTertiary, AppColors.primary, value),
          size: 16,
        ),
      ),
    );
  }

  Widget _buildGenderOption(BuildContext context, String gender) {
    return ListTile(
      title: Text(gender, style: AppTextStyles.bodySemiBold),
      onTap: () => Navigator.pop(context, gender),
      trailing: _controller.text == gender
          ? Icon(Icons.check, color: AppColors.primary)
          : null,
    );
  }
}
