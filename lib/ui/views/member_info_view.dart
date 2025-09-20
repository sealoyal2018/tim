import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MemberInfoView extends StatefulWidget {
  const MemberInfoView({super.key});

  @override
  State<MemberInfoView> createState() => _MemberInfoViewState();
}

class _MemberInfoViewState extends State<MemberInfoView> {
  final _images = [
    "assets/images/pic1.png",
    "assets/images/pic2.png",
    "assets/images/pic3.png",
    "assets/images/pic4.png",
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(child: _buildContent(context)),
            Positioned(
              left: 0,
              top: 0,
              child: IconButton(
                onPressed: () {
                  GoRouter.of(context).pop();
                },
                icon: Icon(Icons.arrow_back_ios_new, color: Color(0xFFADB2C0)),
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.more_horiz, color: Color(0xFFADB2C0)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Container(
      color: Color(0xFFF6F7FA),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 15,
        children: [
          Container(
            padding: EdgeInsets.only(top: 10, bottom: 10),
            color: Color(0xFFFFFFFF),
            child: Column(
              children: [
                SizedBox(
                  height: 88,
                  width: 88,
                  child: Image(
                    fit: BoxFit.fill,
                    image: AssetImage('assets/images/avatar_info.png'),
                  ),
                ),
                Text(
                  'Anny Peter',
                  style: TextStyle(fontSize: 24, color: Color(0xFF262933)),
                ),
                Text(
                  'online',
                  style: TextStyle(fontSize: 14, color: Color(0xFF8A8E9C)),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Love is an act of endless forgiveness, a tender look which becomes a habit.💓',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, color: Color(0xFF262933)),
                  ),
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Color(0xFFFFFFFF),
              border: Border(top: BorderSide(color: Color(0xFFEBEDF5))),
            ),
            child: Column(
              children: [
                _buildNavigateItem(
                  context,
                  "Phone Number",
                  Text(
                    '+1-800-009-1223',
                    style: TextStyle(fontSize: 14, color: Color(0xFF7287EA)),
                  ),
                ),
                _buildNavigateItem(
                  context,
                  "Username",
                  Text(
                    '@annypeter',
                    style: TextStyle(fontSize: 14, color: Color(0xFF7287EA)),
                  ),
                ),
              ],
            ),
          ),

          Container(
            height: 152,
            padding: EdgeInsets.only(left: 10),
            decoration: BoxDecoration(
              color: Color(0xFFFFFFFF),
              border: Border(
                top: BorderSide(color: Color(0xFFEBEDF5)),
                bottom: BorderSide(color: Color(0xFFEBEDF5)),
              ),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 56,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Media',
                        style: TextStyle(
                          fontSize: 17,
                          color: Color(0xFF262933),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.arrow_forward_ios),
                        iconSize: 12,
                        color: Color(0xFFABB0BF),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Row(
                      spacing: 16,
                      children: _images
                          .map(
                            (i) => SizedBox(
                              width: 72,
                              height: 72,
                              child: Image(image: AssetImage(i)),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Container(
            decoration: BoxDecoration(
              color: Color(0xFFFFFFFF),
              border: Border(top: BorderSide(color: Color(0xFFEBEDF5))),
            ),
            child: Column(
              children: [
                _buildNavigateItem(
                  context,
                  "Muted Notifycations",
                  Switch(
                    activeThumbColor: Color(0xFFFFFFFF),
                    activeTrackColor: Color(0xFF7287EA),
                    inactiveThumbColor: Color(0xFFFFFFFF),
                    inactiveTrackColor: Color(0xFF7287EA),
                    padding: EdgeInsets.all(0),
                    splashRadius: 1,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    trackOutlineColor: WidgetStateColor.resolveWith(
                      (s) => Color(0xFF7287EA),
                    ),
                    value: false,
                    onChanged: (v) {},
                  ),
                ),
                _buildNavigateItem(context, "Block Contact"),
              ],
            ),
          ),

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
                "Delete Chat",
                style: TextStyle(color: Color(0xFFE46246)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigateItem(
    BuildContext context,
    String title, [
    Widget? trailing,
    Widget? subTitle,
  ]) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFEBEDF5))),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.all(0),
        title: Text(
          title,
          style: TextStyle(fontSize: 17, color: Color(0xFF262933)),
        ),
        trailing: trailing,
        subtitle: subTitle,
      ),
    );
  }
}
