import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class VoiceView extends StatefulWidget {
  const VoiceView({super.key});

  @override
  State<VoiceView> createState() => _VoiceViewState();
}

class _VoiceViewState extends State<VoiceView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              top: 0,
              child: Container(
                foregroundDecoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/v_bg.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 34, sigmaY: 34),
                  child: Image(
                    image: AssetImage('assets/images/v1.png'),
                    fit: BoxFit.cover,
                    colorBlendMode: BlendMode.darken,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: 0,
              child: RotatedBox(
                quarterTurns: 3,
                child: IconButton(
                  onPressed: () {
                    GoRouter.of(context).pop();
                  },
                  icon: Icon(Icons.arrow_back_ios_new),
                  iconSize: 20,
                  color: Color(0xFFABB0BF),
                ),
              ),
            ),
            Positioned(
              left: 0,
              bottom: 0,
              top: 0,
              right: 0,
              child: Column(
                spacing: 15,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: Image(
                      image: AssetImage('assets/images/avatar_voice.png'),
                      fit: BoxFit.none,
                    ),
                  ),
                  Text(
                    'Anny Peter',
                    style: TextStyle(fontSize: 22, color: Color(0xFFFFFFFF)),
                  ),
                  Text(
                    '01:32:02',
                    style: TextStyle(fontSize: 15, color: Color(0xFFCCCACA)),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    height: 80,
                    child: Row(
                      spacing: 16,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildIconButton(
                          "Message",
                          'assets/images/message.png',
                          () {},
                        ),
                        _buildIconButton(
                          "Loudspeaker",
                          'assets/images/sound.png',
                          () {},
                        ),
                        _buildIconButton(
                          "Mute",
                          'assets/images/mute.png',
                          () {},
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: Container(
                      height: 56,
                      width: 56,
                      color: Color(0xFFE46246),
                      child: IconButton(
                        onPressed: () {
                          GoRouter.of(context).pop();
                        },
                        hoverColor: Color(0xFFE46246),
                        color: Color(0xFFE46246),
                        highlightColor: Color(0xFFE46246),
                        splashColor: Colors.transparent,
                        iconSize: 56,
                        icon: Image(
                          image: AssetImage('assets/images/phone.png'),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconButton(String title, String assetPath, Function onPressed) {
    return SizedBox(
      height: 80,
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: Container(
              color: Color(0xFFA09EA0),
              height: 50,
              width: 50,
              child: Image(image: AssetImage(assetPath)),
            ),
          ),
          Text(title, style: TextStyle(fontSize: 14, color: Color(0xFFC1C0C2))),
        ],
      ),
    );
  }
}
