import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:app/enum/pos_textformfield.dart'; // contains the enum
import 'package:app/helper/style.dart';

class PosTextformfield extends StatelessWidget {
  final TextEditingController? controller;
  final String? label;
  final String? placeholder;
  final Widget? prefixIcon;
  final Widget? surffixIcon;
  final PosTextformFieldValidationRule? rule;
  final bool isObsecure;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;

  const PosTextformfield({
    super.key,
    this.controller,
    this.label,
    this.prefixIcon,
    this.surffixIcon,
    this.placeholder,
    this.rule,
    required this.isObsecure,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500),
      keyboardType: _getTextInputType(),
      obscureText: isObsecure,
      validator: validator,
      onChanged: onChanged,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        hintText: placeholder,
        labelText: label,
        prefixIcon: prefixIcon,
        suffixIcon: surffixIcon,
        fillColor: StyleColor.filledbackground,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: StyleColor.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.all(20),
      ),
    );
  }

  TextInputType _getTextInputType() {
    switch (rule) {
      case PosTextformFieldValidationRule.digitNumber:
        return const TextInputType.numberWithOptions(decimal: false);
      case PosTextformFieldValidationRule.decimalNumber:
        return const TextInputType.numberWithOptions(decimal: true);
      case PosTextformFieldValidationRule.email:
        return TextInputType.emailAddress;
      case PosTextformFieldValidationRule.phone:
        return TextInputType.phone;
      default:
        return TextInputType.text;
    }
  }
}
