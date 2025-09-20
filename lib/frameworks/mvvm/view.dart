import 'package:flutter/widgets.dart';
import 'package:injector/injector.dart';

import 'view_model.dart';

abstract class LsView<T extends LsViewModel> extends StatefulWidget {
  final T vm = Injector.appInstance.get();

  LsView({super.key});

  @override
  State<LsView<T>> createState() => _ViewState<T>();

  Widget build(BuildContext context);
}

class _ViewState<T extends LsViewModel> extends State<LsView<T>> {
  @override
  void initState() {
    widget.vm.onReady(widget);
    super.initState();
  }

  @override
  void dispose() {
    widget.vm.onClose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.build(context);
  }
}
