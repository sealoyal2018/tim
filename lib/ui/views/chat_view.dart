import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  static String meId = "GUID_1";
  static String d = "GUID_2";
  final _messages = <Message>[
    TextChatMessage(
      id: meId,
      avatar: '',
      text: "We couldn't afford to buy a car",
    ),
    TextChatMessage(id: meId, avatar: '', text: "So we took out a \$50,000"),
    TimeMessage(time: 'Mon 20:12'),
    TextChatMessage(
      id: d,
      avatar: 'assets/images/a1.png',
      text: "I just bought a new car",
    ),
    AudioChatMessage(id: d, avatar: 'assets/images/a1.png', duration: "01:02"),
    TextChatMessage(id: meId, avatar: '', text: "Oh! You're so lucky"),
    TimeMessage(time: 'Mon 20:12'),
    TextChatMessage(
      id: d,
      avatar: 'assets/images/a1.png',
      text: "What kinds of bank accounts do you have?",
    ),
    TimeMessage(time: 'Today 15:08'),
    TextChatMessage(
      id: d,
      avatar: 'assets/images/a1.png',
      text: "Why didn't you reply to me? 😔",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xFFFFFFFF),
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              final router = GoRouter.of(context);
              router.pop();
            },
            icon: Icon(Icons.arrow_back_ios, color: Color(0xFFABB0BF)),
          ),
          backgroundColor: Color(0xFFFFFFFF),
          title: SizedBox(
            child: Column(
              children: [
                Text(
                  'Anny Peter',
                  style: TextStyle(fontSize: 17, color: Color(0xFF262933)),
                ),
                Text(
                  'Online',
                  style: TextStyle(fontSize: 14, color: Color(0xFF8A8E9C)),
                ),
              ],
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(0.0),
            child: Divider(height: 0.1, color: Color(0xFFE8EAF3)),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Image.asset('assets/images/mobile.png'),
              iconSize: 20,
              color: Color(0xFFABB0BF),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.more_horiz_outlined),
              color: Color(0xFFABB0BF),
            ),
          ],
          centerTitle: true,
        ),
        body: Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 8, top: 8, right: 8),
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 10,
                    children: _messages
                        .map((m) => _messageItem(context, m))
                        .toList(),
                  ),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: Color(0xFFE8EAF3))),
              ),
              constraints: BoxConstraints(minHeight: 56),
              child: _buildInputArea(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputArea(BuildContext context) {
    return SizedBox(
      child: Row(
        children: [
          IconButton(
            color: Color(0xFFABB0BF),
            onPressed: () {},
            icon: Icon(Icons.emoji_emotions_outlined),
          ),
          Expanded(
            child: SizedBox(
              child: TextField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  border: OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: "Type a message here",
                  hintStyle: TextStyle(color: Color(0xFFABB0BF), fontSize: 15),
                ),
              ),
            ),
          ),
          IconButton(
            color: Color(0xFFABB0BF),
            onPressed: () {},
            icon: Icon(Icons.attach_file),
          ),
        ],
      ),
    );
  }

  Widget _messageItem(BuildContext context, Message message) {
    if (message is TimeMessage) {
      return SizedBox(
        height: 17,
        child: Center(
          child: Text(
            message.time,
            style: TextStyle(fontSize: 14, color: Color(0xFFABB0BF)),
          ),
        ),
      );
    }
    if (message is TextChatMessage) {
      if (message.id == meId) {
        return Container(
          alignment: Alignment.centerRight,
          constraints: BoxConstraints(minHeight: 40),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.0),
              color: Color(0xFFF0F1F5),
            ),
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Text(
              message.text,
              style: TextStyle(fontSize: 14, color: Color(0xFF262933)),
            ),
          ),
        );
      }
      return Container(
        alignment: Alignment.centerLeft,
        constraints: BoxConstraints(minHeight: 40),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                color: Color(0xFFEEF0FC),
                height: 32,
                width: 32,
                child: Image.asset(message.avatar),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0),
                border: Border.all(color: Color(0xFFE8EAF3)),
                color: Colors.transparent,
              ),
              constraints: BoxConstraints(maxWidth: 235),
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Text(
                message.text,
                softWrap: true,
                style: TextStyle(fontSize: 14, color: Color(0xFF262933)),
              ),
            ),
          ],
        ),
      );
    }

    if (message is AudioChatMessage) {
      if (message.id == meId) {
        return Container(
          alignment: Alignment.centerRight,
          constraints: BoxConstraints(minHeight: 40),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.0),
              border: Border.all(color: Color(0xFFE8EAF3)),
              color: Colors.transparent,
            ),
            width: 235,
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                LinearProgressIndicator(value: 10, color: Color(0xFF7287EA)),
                Text(
                  message.duration,
                  softWrap: true,
                  style: TextStyle(fontSize: 14, color: Color(0xFF8A8E9C)),
                ),
              ],
            ),
          ),
        );
      }
      return Container(
        alignment: Alignment.centerLeft,
        height: 64,
        child: Row(
          spacing: 12,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                color: Color(0xFFEEF0FC),
                height: 32,
                width: 32,
                child: Image.asset(message.avatar),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0),
                border: Border.all(color: Color(0xFFE8EAF3)),
                color: Colors.transparent,
              ),
              width: 235,
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Row(
                spacing: 8,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      color: Color(0xFFEEF0FC),
                      height: 40,
                      width: 40,
                      child: Image.asset('assets/images/mobile.png'),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [
                        LinearProgressIndicator(
                          value: 10,
                          color: Color(0xFF7287EA),
                        ),
                        Text(
                          message.duration,
                          softWrap: true,
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF8A8E9C),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      child: Row(
        children: [
          SizedBox(height: 32, width: 32),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

abstract class Message {
  final String id;
  Message({required this.id});
}

abstract class ChatMessage extends Message {
  final String avatar;
  ChatMessage({required super.id, required this.avatar});
}

class TextChatMessage extends ChatMessage {
  final String text;
  TextChatMessage({
    required super.id,
    required super.avatar,
    required this.text,
  });
}

class AudioChatMessage extends ChatMessage {
  final String duration;

  AudioChatMessage({
    required super.id,
    required super.avatar,
    required this.duration,
  });
}

class TimeMessage extends Message {
  final String time;
  TimeMessage({required this.time, super.id = "123123123"});
}
