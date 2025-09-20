import 'package:go_router/go_router.dart';
import 'package:tim/ui/views/chat_view.dart';
import 'package:tim/ui/views/home_view.dart';
import 'package:tim/ui/views/login_view.dart';

final router = GoRouter(routes: [
  GoRoute(path: '/login', builder: (context, state) => LoginView(),),
  GoRoute(path: '/chat', builder: (context, state) => ChatView(),),
  GoRoute(path: '/', builder: (context, state) => HomeView(),)
]);