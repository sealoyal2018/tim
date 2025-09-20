import 'package:signals/signals.dart';
import 'package:tim/frameworks/mvvm/view_model.dart';

class HomeViewModel extends LsViewModel {
  final pageIndex = Signal(0);

  void pageChanged(int? i) {
    pageIndex.value = i ?? 0;
  }
}