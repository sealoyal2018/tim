import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import 'package:tim/frameworks/mvvm/view.dart';
import 'package:tim/ui/views/calls_view.dart';
import 'package:tim/ui/views/chats_view.dart';
import 'package:tim/ui/views/friends_view.dart';
import 'package:tim/ui/views/setting_view.dart';

import '../view_models/home_view_model.dart';

class HomeView extends LsView<HomeViewModel> {
  final views = [ChatsView(), CallsView(), FriendsView(), SettingView()];

  HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Watch(
          (_) => IndexedStack(index: vm.pageIndex.value, children: views),
        ),
        bottomNavigationBar: Watch(
          (context) => BottomNavigationBar(
            backgroundColor: Colors.white,
            currentIndex: vm.pageIndex.value,
            unselectedItemColor: Color(0xFFABB0BF),
            selectedItemColor: Color(0xFF7287EA),
            onTap: vm.pageChanged,
            type: BottomNavigationBarType.fixed,
            useLegacyColorScheme: false,
            unselectedFontSize: 12,
            selectedFontSize: 12,
            landscapeLayout: BottomNavigationBarLandscapeLayout.centered,
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.message),
                label: 'Chats',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.message),
                label: 'Calls',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.message),
                label: 'Friends',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.message),
                label: 'Settings',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
