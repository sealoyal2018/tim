import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CallsView extends StatefulWidget {
  const CallsView({super.key});

  @override
  State<CallsView> createState() => _CallsViewState();
}

class _CallsViewState extends State<CallsView> {
  final _outcomeImg = "assets/images/outcome.png";
  final incoming = "assets/images/income.png";

  final items = ([
    CallItem(
      avatar: "assets/images/a7.png",
      name: "Duane Jazmyn",
      type: CallType.incoming,
      duration: "40 min",
    ),
    CallItem(
      avatar: "assets/images/a2.png",
      name: "Esha Chikere",
      type: CallType.outgoing,
      duration: "2 h",
    ),
    CallItem(
      avatar: "assets/images/a1.png",
      name: "Anny Peter",
      type: CallType.incoming,
      duration: "40 min",
    ),
    CallItem(
      avatar: "assets/images/a5.png",
      name: "Heaven Sparrow",
      type: CallType.outgoing,
      duration: "22 min",
    ),
    CallItem(
      avatar: "assets/images/a4.png",
      name: "Piety Candi",
      type: CallType.incoming,
      duration: "40 min",
    ),
  ]);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Calls',
          style: TextStyle(fontSize: 34, color: Colors.white),
        ),
        backgroundColor: Color(0xFF7287EA),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Image.asset(
              'assets/images/add_call.png',
              width: 24,
              height: 24,
            ), // Icon(Icons.mode_edit_outline, size: 24, color: Colors.white),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, i) {
          final chat = items[i];
          return _buildCallItem(context, chat);
        },
      ),
    );
  }

  Widget _buildCallItem(BuildContext context, CallItem item) {
    // return Container(
    //   height: 80,
    //   child: Row(
    //     children: [
    //       Image.asset(chat.avatar),
    //       Expanded(child: SizedBox(child: Row())),
    //     ],
    //   ),
    // );

    final iconPath = item.type == CallType.incoming
        ? this.incoming
        : this._outcomeImg;
    return ListTile(
      onTap: () {
        GoRouter.of(context).push('/voice');
      },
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
      subtitle: Row(
        children: [
          Image.asset(iconPath, width: 16, height: 16),
          Text(
            item.type == CallType.incoming
                ? 'Incoming (${item.duration})'
                : 'Outgoing (${item.duration})',
            style: TextStyle(fontSize: 12, color: Color(0xFF8A8E9C)),
          ),
        ],
      ),
      isThreeLine: false,
      trailing: SizedBox(
        child: Text(
          item.dateTime,
          style: TextStyle(fontSize: 10, color: Color(0xFFABB0BF)),
        ),
      ),
    );
  }
}

class CallItem {
  final String avatar;
  final String name;
  final String dateTime;
  final String duration;
  final CallType type;

  CallItem({
    required this.avatar,
    required this.name,
    required this.type,
    required this.duration,
    this.dateTime = '10:40 AM',
  });
}

enum CallType { incoming, outgoing }
