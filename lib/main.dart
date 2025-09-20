import 'package:flutter/material.dart';
import 'package:tim/app.dart';
import 'package:tim/di.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DendepencyInjection.initailize();
  runApp(const App());
}
