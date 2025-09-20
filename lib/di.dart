import 'package:injector/injector.dart';
import 'package:tim/ui/view_models/home_view_model.dart';
import 'package:tim/ui/view_models/login_view_model.dart';


class DendepencyInjection {

  static void initailize(){
    Injector.appInstance.registerSingleton(()=> HomeViewModel());
    Injector.appInstance.registerSingleton(()=> LoginViewModel());
  }
}