import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/extensions.dart';
import '../utils/responsive_helper.dart';
import 'app_text.dart';

class CustomTextField extends StatelessWidget {
  final String? label;
  final String? hint;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int? maxLines;
  final int? maxLength;
  final bool enabled;
  final TextInputAction? textInputAction;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatters;
  final bool readOnly;
  final VoidCallback? onTap;

  const CustomTextField({
    super.key,
    this.label,
    this.hint,
    this.controller,
    this.validator,
    this.keyboardType,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines = 1,
    this.maxLength,
    this.enabled = true,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.focusNode,
    this.inputFormatters,
    this.readOnly = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          AppText.caption(
            label!,
            fontWeight: FontWeight.w600,
            color: context.colors.onSurface,
            fontSize: ResponsiveHelper.fontSize(14),
          ),
          SizedBox(height: ResponsiveHelper.height(8)),
        ],
        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          obscureText: obscureText,
          maxLines: maxLines,
          maxLength: maxLength,
          enabled: enabled,
          textInputAction: textInputAction,
          onChanged: onChanged,
          onFieldSubmitted: onSubmitted,
          focusNode: focusNode,
          inputFormatters: inputFormatters,
          readOnly: readOnly,
          onTap: onTap,
          onTapOutside: (event) => FocusScope.of(context).unfocus(),
          style: context.theme.textTheme.bodyMedium?.copyWith(
            color: context.colors.onSurface,
            fontSize: ResponsiveHelper.fontSize(14),
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: context.theme.textTheme.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
              fontSize: ResponsiveHelper.fontSize(12),
            ),
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }
}
