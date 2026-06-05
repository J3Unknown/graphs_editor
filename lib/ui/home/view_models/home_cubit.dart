import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphs_editor/data/models/project/project.dart';
import 'package:graphs_editor/data/repositories/home_repo.dart';
import 'package:graphs_editor/ui/home/view_models/home_states.dart';

class HomeCubit extends Cubit<HomeStates>{
  HomeCubit() : super(HomeInitState());

  static HomeCubit get(BuildContext context) => BlocProvider.of(context);
  List<Project> projects = [];

  void retrieveProjects() async{
    emit(HomeGetStoredProjectsLoadingState());

    try{
      if(await HomeRepo.init()){
        projects = HomeRepo.projects;
        emit(HomeGetStoredProjectsSuccessState());
        return; 
      } else {
        emit(HomeGetStoredProjectsErrorState());
      }
    } catch (e) {
      emit(HomeGetStoredProjectsErrorState());
    }
  }

  void createProject(String projectName) async{
    emit(HomeCreateProjectLoadingState());
    try{
      if(await HomeRepo.createProject(projectName)){
        projects = [];
        projects = HomeRepo.projects;
        emit(HomeCreateProjectSuccessState());
      } else {
        emit(HomeCreateProjectErrorState());
      }
    } catch (e){
      emit(HomeCreateProjectErrorState());
    }
  }
  
  void deleteProject(Project project) async{
    emit(HomeDeleteProjectLoadingState());
    try{
      if(await HomeRepo.deleteProject(project)){
        projects = [];
        projects = HomeRepo.projects;
        emit(HomeDeleteProjectSuccessState());
      } else {
        emit(HomeDeleteProjectErrorState());
      }
    } catch (e){
      emit(HomeDeleteProjectErrorState());
    }
  }


  void search(String name){
    if(name.isEmpty){
      projects = HomeRepo.projects;
    }else {
      projects = HomeRepo.projects.where((e) => e.projectName.toLowerCase().contains(name)).toList();
    }
    emit(HomeSearchState());
  }
}