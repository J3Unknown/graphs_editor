import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:graphs_editor/ui/core/widgets/default_button.dart';
import 'package:graphs_editor/ui/core/widgets/default_home_project_card.dart';
import 'package:graphs_editor/ui/core/widgets/default_text_field.dart';
import 'package:graphs_editor/ui/home/view_models/home_cubit.dart';
import 'package:graphs_editor/ui/home/view_models/home_states.dart';
import 'package:graphs_editor/utils/colors_manager.dart';
import 'package:graphs_editor/utils/constants_manager.dart';
import 'package:graphs_editor/utils/routes_manager.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController searchController;
  late HomeCubit cubit;
  late Debouncer debouncer;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    debouncer = Debouncer(delay: Duration(milliseconds: 300));
    cubit = HomeCubit.get(context);
    cubit.retrieveProjects();
  }
  @override
  void dispose() {
    super.dispose();
    searchController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      listener: (context, state) {
        if(state is HomeCreateProjectSuccessState){
          GoRouter.of(context).push(RoutesManager.editor, extra: cubit.projects.last);
        }
      },
      builder: (context, state) => Scaffold(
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
                onChanged: (value) {
                  debouncer.call(() => cubit.search(searchController.text));
                },
              ),
            ],
          ),
        ),
        body: state is HomeCreateProjectLoadingState || state is HomeGetStoredProjectsLoadingState
            ? Center(child: CircularProgressIndicator())
            : cubit.projects.isNotEmpty
                ? ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                    itemBuilder: (context, index) => DefaultHomeProjectCard(project: cubit.projects[index],), 
                    separatorBuilder: (_, _) => SizedBox(height: 4,), 
                    itemCount: cubit.projects.length
                  )
                : Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text('No projects yet!!\nAdd a new project and unleash your creativity', style: Theme.of(context).textTheme.titleLarge!.copyWith(color: ColorsManager.secondaryText), textAlign: TextAlign.center,),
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
                            DefaultButton(
                              title: 'Submit',
                              onPressed: (){
                                if(!formKey.currentState!.validate())return;
                                cubit.createProject(titleController.text);
                                Navigator.pop(context);        
                              },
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
      ),
    );
  }
}




