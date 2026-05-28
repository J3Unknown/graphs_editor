import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:graphs_editor/ui/core/widgets/default_text_field.dart';
import 'package:graphs_editor/utils/assets_manager.dart';
import 'package:graphs_editor/utils/colors_manager.dart';
import 'package:graphs_editor/utils/routes_manager.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController searchController;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
  }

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
            DefaultTextField(
              controller: searchController,
              hint: 'Search in your projects',
              prefixIcon: Icons.search,
            ),
          ],
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
        itemBuilder: (context, index) => SizedBox(
          height: 100,
          child: InkWell(
            onTap: () => GoRouter.of(context).push(RoutesManager.editor),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                child: Row(
                  spacing: 16,
                  children: [
                    //TODO: change the color of the icon into the asserted color at project creation
                    DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: ColorsManager.blue
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Image.asset(AssetsManager.graphIconPng, fit: BoxFit.contain, height: 30, width: 30,),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        mainAxisAlignment: .center,
                        children: [
                          Row(
                            children: [
                              Expanded(child: Text('This is a placeholder text which is supposed to exceed the width', style: Theme.of(context).textTheme.titleLarge, maxLines: 1, overflow: TextOverflow.ellipsis,)),
                              IconButton(
                                onPressed: () {}, 
                                icon: Icon(Icons.more_vert_rounded)
                              )
                            ],
                          ),
                          Text('${index+2} nodes • ${index+1} edges • $index steps', style: Theme.of(context).textTheme.labelLarge!.copyWith(color: ColorsManager.secondaryText), maxLines: 1, overflow: TextOverflow.ellipsis,)
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ), 
        separatorBuilder: (_, _) => SizedBox(height: 4,), 
        itemCount: 10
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
            GlobalKey<FormState> formKey = GlobalKey<FormState>();
            TextEditingController titleController = TextEditingController();
            showModalBottomSheet(
              isScrollControlled: true,
              useSafeArea: true,
              context: context, 
              builder: (context) {
                return Padding(
                  padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 32, top: 16, right: 16, left: 16),
                  child: SingleChildScrollView(
                    child: Form(
                      key: formKey,
                      child: Column(
                        spacing: 16,
                        crossAxisAlignment: .start,
                        children: [
                          DefaultTextField(
                            title: 'Project Name *',
                            controller: titleController,
                            validator: (value){
                              if(value != null && value.trim().isNotEmpty) return null;
                              return 'This Field is Reqiured';
                            },
                          ),
                          SizedBox(
                            height: 56,
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: (){
                                if(!formKey.currentState!.validate())return;
                              }, 
                              child: Text('Submit')
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                );
              }
            );
          },
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}

