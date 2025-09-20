import 'package:go_router/go_router.dart';
import 'package:tim/ui/views/chat_view.dart';
import 'package:tim/ui/views/home_view.dart';
import 'package:tim/ui/views/login_view.dart';
import 'package:tim/ui/views/member_info_view.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: '/login', builder: (context, state) => LoginView()),
    GoRoute(path: '/chat', builder: (context, state) => ChatView()),
    GoRoute(
      path: '/member_info',
      builder: (context, state) => MemberInfoView(),
    ),
    GoRoute(path: '/', builder: (context, state) => HomeView()),
  ],
);
