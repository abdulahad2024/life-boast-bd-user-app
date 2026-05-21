import 'package:flutter/material.dart';

class CustomDropdownField extends StatelessWidget {
  final String title;
  final String hint;
  final String? value;
  final List<String> items;
  final Function(String?) onChanged;
  final String? Function(String?)? validator;
  final String? disabledHint;
  final bool isEnabled;

  const CustomDropdownField({
    super.key,
    required this.title,
    required this.hint,
    required this.items,
    required this.onChanged,
    this.value,
    this.validator,
    this.disabledHint,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value?.isEmpty ?? true ? null : value,
          hint: Text(hint, style: const TextStyle(fontSize: 14)),
          disabledHint: Text(disabledHint ?? hint, style: const TextStyle(fontSize: 14)),
          isExpanded: true,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Theme.of(context).primaryColor),
            ),
            filled: !isEnabled,
            fillColor: isEnabled ? Colors.transparent : Colors.grey.shade100,
          ),
          items: isEnabled
              ? items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item, style: const TextStyle(fontSize: 14)),
            );
          }).toList()
              : null,
          onChanged: isEnabled ? onChanged : null,
          validator: validator,
        ),
      ],
    );
  }
}