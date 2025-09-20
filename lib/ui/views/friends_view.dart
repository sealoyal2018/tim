import 'package:flutter/material.dart';

class FriendsView extends StatefulWidget {
  const FriendsView({super.key});

  @override
  State<FriendsView> createState() => _FriendsViewState();
}

class _FriendsViewState extends State<FriendsView> {
  final items = ([
    Friend(
      name: "Anny Peter",
      avatar: "assets/images/a1.png",
      dateTime: "Online",
    ),
    Friend(
      name: "Esha Chikere",
      avatar: "assets/images/a2.png",
      dateTime: "Last seen at 6:20 PM",
    ),
    Friend(
      name: "Dann Brodie",
      avatar: "assets/images/f1.png",
      dateTime: "Last seen at 6:20 PM",
    ),
    Friend(
      name: "Duane Jazmyn",
      avatar: "assets/images/a7.png",
      dateTime: "Online",
    ),
    Friend(
      name: "Heaven Sparrow",
      avatar: "assets/images/a5.png",
      dateTime: "Last seen at 6:20 PM",
    ),
    Friend(
      name: "Demarcus Jazmyn",
      avatar: "assets/images/f1.png",
      dateTime: "Online",
    ),
    Friend(
      name: "Emmaless Alivia",
      avatar: "assets/images/f1.png",
      dateTime: "Last seen at 6:20 PM",
    ),
    Friend(
      name: "Arnold Peter",
      avatar: "assets/images/f1.png",
      dateTime: "Last seen at 6:20 PM",
    ),
    Friend(
      name: "Piety Candi",
      avatar: "assets/images/a4.png",
      dateTime: "Online ",
    ),
  ]);
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Color(0xFF7287EA),
          height: 56,
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Friends ',
                style: TextStyle(fontSize: 34, color: Colors.white),
              ),
              IconButton(
                onPressed: () {},
                icon: Image.asset(
                  'assets/images/add_friends.png',
                  width: 24,
                  height: 24,
                ), // Icon(Icons.mode_edit_outline, size: 24, color: Colors.white),
              ),
            ],
          ),
        ),
        Container(
          color: Color(0xFF7287EA),
          height: 60,
          padding: EdgeInsets.symmetric(horizontal: 16,vertical: 0),
          child: SizedBox(
            height: 10,
            child: TextField(
              decoration: InputDecoration(
                contentPadding: EdgeInsets.all(0),
                visualDensity: VisualDensity.compact,
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: Color(0xFFABB0BF),
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(8.0),
                  gapPadding: 0.0,
                ),
                fillColor: Color(0xFF6176D9),
                filled: true,
                hintText: 'Search',
                hintStyle: TextStyle(fontSize: 17, color: Color(0xFFD3D9F4)),
              ),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, i) {
              final chat = items[i];
              return _buildCallItem(context, chat);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCallItem(BuildContext context, Friend item) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      title: Text(
        item.name,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xFF262933),
        ),
      ),
      leading: SizedBox(child: Image.asset(item.avatar, width: 48, height: 48)),
      subtitle: Text(
        item.dateTime,
        style: TextStyle(fontSize: 12, color: Color(0xFF8A8E9C)),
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
