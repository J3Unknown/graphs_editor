import 'package:flutter/material.dart';
import 'package:graphs_editor/utils/colors_manager.dart';

class DefaultTextField extends StatelessWidget {
  const DefaultTextField({
    super.key,
    required this.controller,
    this.validator,
    this.title,
    this.hint,
    this.prefixIcon
  });

  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String? title;
  final String? hint;
  final IconData? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      spacing: 8,
      children: [
        if(title!=null)Text(title??''),
        TextFormField(
          controller: controller,
          validator: validator,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: ColorsManager.navy),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Theme.of(context).primaryColor),
            ),
            filled: true,
            fillColor: ColorsManager.navy,
            prefixIcon: prefixIcon != null?Icon(prefixIcon, color: ColorsManager.grey,):null,
            hint: Text(hint??'', style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: ColorsManager.grey),),
          ),
          cursorColor: Theme.of(context).primaryColor,
        ),
      ],
    );
  }
}