import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:graphs_editor/data/models/project/project.dart';
import 'package:graphs_editor/ui/editor/view_models/editor/editor_cubit.dart';
import 'package:graphs_editor/ui/editor/view_models/graph/graph_cubit.dart';
import 'package:graphs_editor/ui/editor/widgets/editor_screen.dart';
import 'package:graphs_editor/ui/home/view_models/home_cubit.dart';
import 'package:graphs_editor/ui/home/widgets/home_screen.dart';
import 'package:graphs_editor/ui/splash_screen/widgets/splash_screen.dart';
import 'package:graphs_editor/ui/viewport/widgets/graph_viewport.dart';
import 'package:graphs_editor/ui/viewport/view_models/viewer_bloc.dart';

class RoutesManager {
  static final String splashScreen = '/';
  static final String onBoarding = '/on-boarding';
  static final String home = '/home';
  static final String editor = '/editor';

  static final router = GoRouter(
    initialLocation: splashScreen,
    routes: [
      GoRoute(path: splashScreen, builder: (context, state) => SplashScreen() ),
      GoRoute(path: onBoarding, builder: (context, state) => GraphViewport()),
      GoRoute(path: home, builder: (context, state) => BlocProvider(create: (context) => HomeCubit(), child: HomeScreen())),
      GoRoute(
        path: editor, 
        builder: (context, state) {
          final Project project = state.extra as Project;
          return MultiBlocProvider(
            providers: [
              BlocProvider(create:(context) => ViewerBloc()),
              BlocProvider(create:(context) => EditorCubit()),
              BlocProvider(create:(context) => GraphCubit()),
            ] , 
            child: EditorScreen(project: project)
          );
        } 
      ),
    ]
  );
}