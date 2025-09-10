//form_container.dart

import 'package:flutter/material.dart';
import 'package:doseup/config/theme.dart';

class FormContainerWidget extends StatefulWidget {
  final TextEditingController? controller;
  final Key? fieldKey;
  final bool? isPasswordField;
  final String? hintText;
  final String? labelText;
  final String? helperText;
  final FormFieldSetter<String>? onSaved;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onFieldSubmitted;
  final TextInputType? inputType;
  final Widget? prefixIcon;
  final Color textColor;

  const FormContainerWidget({
    this.controller,
    this.isPasswordField = false,
    this.fieldKey,
    this.hintText,
    this.labelText,
    this.helperText,
    this.onSaved,
    this.validator,
    this.onFieldSubmitted,
    this.inputType,
    this.prefixIcon,
    this.textColor = AppTheme.textDark,
    super.key,
  });

  @override
  State<FormContainerWidget> createState() => _FormContainerWidgetState();
}

class _FormContainerWidgetState extends State<FormContainerWidget> {
  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: AppTheme.secondaryBlue.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        key: widget.fieldKey,
        controller: widget.controller,
        obscureText: widget.isPasswordField == true ? _isObscured : false,
        keyboardType: widget.inputType,
        style: TextStyle(
          color: widget.textColor,
          fontFamily: 'Roboto',
          fontSize: 16,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppTheme.secondaryBlue.withOpacity(0.05),
          hintText: widget.hintText,
          labelText: widget.labelText,
          prefixIcon: widget.prefixIcon,
          labelStyle: TextStyle(
            color: AppTheme.textDark.withOpacity(0.6),
            fontFamily: 'Roboto', // Changed to Roboto
          ),
          hintStyle: TextStyle(
            color: AppTheme.textDark.withOpacity(0.4),
            fontFamily: 'Roboto', // Changed to Roboto
          ),
          helperText: widget.helperText,
          helperStyle: TextStyle(
            color: AppTheme.textDark.withOpacity(0.6),
            fontFamily: 'Roboto', // Changed to Roboto
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: AppTheme.primaryBlue.withOpacity(0.1)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: AppTheme.primaryBlue.withOpacity(0.1)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: AppTheme.primaryBlue, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: AppTheme.errorRed),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: AppTheme.errorRed, width: 1.5),
          ),
          suffixIcon: widget.isPasswordField == true
              ? IconButton(
            icon: Icon(
              _isObscured ? Icons.visibility_off : Icons.visibility,
              color: AppTheme.primaryBlue.withOpacity(0.7),
            ),
            onPressed: () {
              setState(() {
                _isObscured = !_isObscured;
              });
            },
          )
              : null,
        ),
        onSaved: widget.onSaved,
        validator: widget.validator,
        onFieldSubmitted: widget.onFieldSubmitted,
      ),
    );
  }
}
