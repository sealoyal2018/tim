import 'dart:async';

import 'view.dart';


abstract class LsViewModel {
  FutureOr<void> onInit() {}

  FutureOr<void> onReady(LsView<LsViewModel> view) {}

  FutureOr<void> onClose() {}

  FutureOr onDispose() {}
}
