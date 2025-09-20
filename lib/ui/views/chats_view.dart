import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChatsView extends StatefulWidget {
  const ChatsView({super.key});

  @override
  State<ChatsView> createState() => _ChatsViewState();
}

class _ChatsViewState extends State<ChatsView> {
  final chats = ([
    Chat(
      avatar: "assets/images/a1.png",
      name: "Anny Peter",
      content: "Why didn't you reply to me?",
      count: 2,
    ),
    Chat(
      avatar: "assets/images/a2.png",
      name: "Esha Chikere",
      content: "I don't know I think it's nice.",
    ),
    Chat(
      avatar: "assets/images/a3.png",
      name: "Wanna Bear",
      content: "Esha: I've a saving account in th..",
    ),
    Chat(
      avatar: "assets/images/a4.png",
      name: "Piety Candi",
      content: "What is short 😔 long term go ...",
    ),
    Chat(
      avatar: "assets/images/a5.png",
      name: "Heaven Sparrow",
      content: "Let me see tha for you!",
    ),
    Chat(
      avatar: "assets/images/a6.png",
      name: "My Family",
      content: "Esha: Let's make a party at my h...",
    ),
    Chat(
      avatar: "assets/images/a7.png",
      name: "Duane Jazmyn",
      content: "Where is the closest ATM to you ...",
    ),
  ]);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Chats',
          style: TextStyle(fontSize: 34, color: Colors.white),
        ),
        backgroundColor: Color(0xFF7287EA),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Image.asset(
              'assets/images/add_message.png',
              width: 24,
              height: 24,
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, i) {
          final chat = chats[i];
          return _buildChatItem(context, chat);
        },
      ),
    );
  }

  Widget _buildChatItem(BuildContext context, Chat chat) {
    // return Container(
    //   height: 80,
    //   child: Row(
    //     children: [
    //       Image.asset(chat.avatar),
    //       Expanded(child: SizedBox(child: Row())),
    //     ],
    //   ),
    // );
    return ListTile(
      onTap: (){
        final router = GoRouter.of(context);
        router.push('/chat', extra: 12);
      },
      contentPadding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      title: Text(
        chat.name,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xFF262933),
        ),
      ),
      leading: SizedBox(child: Image.asset(chat.avatar, width: 48, height: 48)),
      subtitle: Text(
        chat.content,
        style: TextStyle(fontSize: 12, color: Color(0xFF8A8E9C)),
      ),
      isThreeLine: false,
      trailing: SizedBox(
        child: Column(
          spacing: 9,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              chat.dateTime,
              style: TextStyle(fontSize: 10, color: chat.count>0? Color(0xFF7287EA): Color(0xFFABB0BF)),
            ),
            SizedBox(
              height: 20,
              width: 20,
              child: chat.count > 0
                  ? Badge.count(
                      backgroundColor: Color(0xFF7287EA),
                      count: chat.count,
                      isLabelVisible: true,
                      smallSize: 10,
                      largeSize: 10,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class Chat {
  final String avatar;
  final String name;
  final String dateTime;
  final String content;
  final int count;

  Chat({
    required this.avatar,
    required this.name,
    required this.content,
    this.count = 0,
    this.dateTime = '12:00 AM',
  });
}
