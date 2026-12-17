import 'package:flutter/material.dart';

class CustomCheckbox extends StatelessWidget {
  const CustomCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onChanged(!value);
      },
      child: Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          color: value ? const Color(0xffCBCBCB) : const Color(0xffFFFFFF),
          border: Border.all(color: const Color(0xffCBCBCB)),
          borderRadius: BorderRadius.circular(3),
        ),
        child: value
            ? const Icon(Icons.check, size: 9, color: Color(0xffFF3951))
            : null,
      ),
    );
  }
}
