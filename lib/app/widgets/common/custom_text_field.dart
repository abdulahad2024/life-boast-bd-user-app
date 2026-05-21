import 'package:flutter/material.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';

class CustomTextField extends StatefulWidget {
  final String? title, helperText;
  final String hintText;
  final bool isPassword;
  final IconData? icon;
  final TextEditingController? controller;
  final int maxLines;
  final bool? readOnly;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  // নতুন যোগ করা হয়েছে:
  final Function(String)? onChanged;

  const CustomTextField({
    super.key,
    this.title,
    required this.hintText,
    this.isPassword = false,
    this.icon,
    this.controller,
    this.maxLines = 1,
    this.readOnly = false,
    this.validator,
    this.keyboardType,
    this.suffixIcon,
    this.helperText,
    this.onChanged, // কনস্ট্রাক্টরে অ্যাড করা হয়েছে
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null) ...[
          Text(
            widget.title!,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
        ],

        TextFormField(
          readOnly: widget.readOnly ?? false,
          controller: widget.controller,
          obscureText: _obscureText,
          // onChanged প্রপার্টি এখানে কল করা হয়েছে
          onChanged: widget.onChanged,
          maxLines: widget.isPassword ? 1 : widget.maxLines,
          validator: widget.validator,
          keyboardType: widget.keyboardType,
          style: const TextStyle(fontSize: 15, color: Colors.black87),
          decoration: InputDecoration(
            hintText: widget.hintText,
            helperText: widget.helperText,
            hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            prefixIcon: widget.icon != null
                ? Icon(widget.icon, color: Colors.grey.shade600, size: 20)
                : null,
            suffixIcon: widget.isPassword
                ? IconButton(
              icon: Icon(
                _obscureText
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: Colors.grey.shade600,
                size: 20,
              ),
              onPressed: () {
                setState(() {
                  _obscureText = !_obscureText;
                });
              },
            )
                : widget.suffixIcon,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade200, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.redAccent, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
            ),
            errorStyle: const TextStyle(fontSize: 12, color: Colors.redAccent),
          ),
        ),
      ],
    );
  }
}