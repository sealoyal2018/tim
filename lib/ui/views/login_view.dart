import 'package:flutter/material.dart';
import 'package:tim/frameworks/mvvm/view.dart';

import '../view_models/login_view_model.dart';

class LoginView extends LsView<LoginViewModel> {
  LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text("TIM"),
          SizedBox(height: 80),
          SizedBox(height: 30, child: TextField()),
          TextField(),
          FilledButton(onPressed: () {}, child: Text('登录')),
          Radio(value: 0),
        ],
      ),
    );
  }
}
