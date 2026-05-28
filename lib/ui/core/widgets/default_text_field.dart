import 'package:flutter/material.dart';
import 'package:graphs_editor/utils/colors_manager.dart';

class DefaultTextField extends StatelessWidget {
  const DefaultTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: ColorsManager.grey),
        ),
        filled: true,
        fillColor: ColorsManager.grey,
        prefixIcon: Icon(Icons.search, color: ColorsManager.grey1,),
        hint: Text('Search in your projects', style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: ColorsManager.grey1),),
      ),
    );
  }
}