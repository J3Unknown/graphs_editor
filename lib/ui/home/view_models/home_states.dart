abstract class HomeStates {}

final class HomeInitState extends HomeStates{}

final class HomeGetStoredProjectsLoadingState extends HomeStates{}
final class HomeGetStoredProjectsSuccessState extends HomeStates{}
final class HomeGetStoredProjectsErrorState extends HomeStates{}

final class HomeCreateProjectLoadingState extends HomeStates{}
final class HomeCreateProjectSuccessState extends HomeStates{}
final class HomeCreateProjectErrorState extends HomeStates{}

final class HomeDeleteProjectLoadingState extends HomeStates{}
final class HomeDeleteProjectSuccessState extends HomeStates{}
final class HomeDeleteProjectErrorState extends HomeStates{}

final class HomeSearchState extends HomeStates{}