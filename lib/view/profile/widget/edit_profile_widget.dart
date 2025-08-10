
import 'package:flutter/material.dart';

class EditProfileWidget extends StatefulWidget {
  final String label;
  final String hintText;
  final TextInputType keyboardType;
  final String? initialValue;
  final IconData? prefixIcon;
  final bool isRequired;
  final String? Function(String?)? validator;
  final TextEditingController? controller;

  const EditProfileWidget({
    super.key,
    required this.label,
    required this.hintText,
    required this.keyboardType,
    this.initialValue,
    this.prefixIcon,
    this.isRequired = false,
    this.validator,
    this.controller,
  });

  @override
  State<EditProfileWidget> createState() => _EditProfileWidgetState();
}

class _EditProfileWidgetState extends State<EditProfileWidget> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      initialValue: widget.controller == null ? widget.initialValue : null,
      keyboardType: widget.keyboardType,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon != null ? Icon(widget.prefixIcon) : null,
        border: const OutlineInputBorder(),
      ),
      validator: widget.validator ??
          (widget.isRequired
              ? (value) {
                  if (value == null || value.isEmpty) {
                    return '${widget.label} is required';
                  }
                  return null;
                }
              : null),
    );
  }
}
