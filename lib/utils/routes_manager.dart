import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:graphs_editor/ui/home/widgets/home_screen.dart';
import 'package:graphs_editor/ui/viewport/widgets/graph_viewport.dart';
import 'package:graphs_editor/ui/viewport/view_models/viewer_bloc.dart';

class RoutesManager {
  static final String splashScreen = '/';
  static final String onBoarding = '/on-boarding';
  static final String home = '/home';
  static final String editor = '/editor';

  static final router = GoRouter(
    initialLocation: home,
    routes: [
      GoRoute(path: splashScreen, builder: (context, state) => GraphViewport() ),
      GoRoute(path: onBoarding, builder: (context, state) => GraphViewport()),
      GoRoute(path: home, builder: (context, state) => HomeScreen()),
      GoRoute(path: editor, builder: (context, state) => BlocProvider(create: (context) => ViewerBloc() , child: GraphViewport()) ),
    ]
  );
}