import 'package:flutter/material.dart';
import 'package:graphs_editor/ui/core/widgets/default_text_field.dart';
import 'package:graphs_editor/utils/colors_manager.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 170,
        title: Column(
          mainAxisAlignment: .start,
          crossAxisAlignment: .start,
          spacing: 8,
          children: [
            Text('Hello 👋', style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: ColorsManager.secondaryText),),
            Text('My Projects', style: Theme.of(context).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold)),
            DefaultTextField(),
          ],
        ),
      ),
      floatingActionButton: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          boxShadow: [
            BoxShadow(
              blurRadius: 8,
              blurStyle: BlurStyle.normal,
              color: ColorsManager.darkThemeAccent
            )
          ]
        ),
        child: FloatingActionButton(
          onPressed: (){
            
          },
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}

