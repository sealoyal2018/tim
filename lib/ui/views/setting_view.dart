import 'package:flutter/material.dart';

class SettingView extends StatefulWidget {
  const SettingView({super.key});

  @override
  State<SettingView> createState() => _SettingViewState();
}

class _SettingViewState extends State<SettingView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F7FA),
      appBar: AppBar(
        title: Text(
          'Settings ',
          style: TextStyle(fontSize: 34, color: Colors.white),
        ),
        backgroundColor: Color(0xFF7287EA),
      ),
      body: Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 80,
            child: ListTile(
              tileColor: Colors.white,
              contentPadding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              leading: Image.asset(
                'assets/images/avatar.png',
                width: 48,
                height: 48,
              ),
              title: Text(
                'Eliezer Pujols',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF262933),
                ),
              ),
              subtitle: Text(
                '+1-800-009-1223',
                style: TextStyle(fontSize: 12, color: Color(0xFF8A8E9C)),
              ),
              trailing: Image.asset(
                'assets/images/arrow_right.png',
                width: 24,
                height: 24,
              ),
            ),
          ),

          _buildNavigate(context, [
            "General",
            "Notifications & Sounds",
            "Chats",
          ]),

          _buildNavigate(context, [
            "Data & Storage Usage",
            "Privacity & Security",
            "Help",
          ]),

          _buildNavigate(context, ["Help"]),

          Container(
            height: 48,
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                shadowColor: Colors.transparent,
                side: BorderSide(color: Color(0xFFE8EAF3)),
              ),
              child: Text(
                "Log Out",
                style: TextStyle(color: Color(0xFFE46246)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigate(BuildContext context, List<String> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(width: 1.0, color: Color(0xFFEEEFF5))),
      ),
      child: Column(
        children: items.map((s) => _buildNavigateItem(context, s)).toList(),
      ),
    );
  }

  Widget _buildNavigateItem(BuildContext context, String item) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(width: 1.0, color: Color(0xFFEEEFF5)),
        ),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        title: Text(
          item,
          style: TextStyle(fontSize: 16, color: Color(0xFF262933)),
        ),
        trailing: Image.asset(
          'assets/images/arrow_right.png',
          width: 24,
          height: 24,
        ),
      ),
    );
  }
}

class Friend {
  final String avatar;
  final String name;
  final String dateTime;

  Friend({required this.name, required this.avatar, required this.dateTime});
}

enum CallType { incoming, outgoing }
