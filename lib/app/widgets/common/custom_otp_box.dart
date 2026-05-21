import 'package:flutter/material.dart';

class CustomOtpBox extends StatelessWidget {
  const CustomOtpBox({
    super.key,
    required this.context,
    required this.controller,
    required this.first,
    required this.last,
  });

  final BuildContext context;
  final TextEditingController controller;
  final bool first;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),

      height: 68,
      width: (MediaQuery.of(context).size.width - 110) / 4,

      alignment: Alignment.center,

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        border: Border.all(
          color: controller.text.isNotEmpty
              ? theme.colorScheme.primary
              : Colors.grey.shade300,
          width: controller.text.isNotEmpty ? 2 : 1.3,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: TextFormField(
        controller: controller,
        autofocus: first,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,

        style: theme.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.primary,
          letterSpacing: 1,
        ),

        decoration: const InputDecoration(
          counterText: "",
          filled: false,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),

        onChanged: (value) {
          if (value.length == 1 && last == false) {
            FocusScope.of(context).nextFocus();
          }

          if (value.isEmpty && first == false) {
            FocusScope.of(context).previousFocus();
          }
        },
      ),
    );
  }
}