import 'package:get/get.dart';
import '../Api services/feeder1_control.dart';

class Feeder1Controller extends GetxController {
  final _isFeeding = false.obs;
  bool get isFeeding => _isFeeding.value;

  final Feeder1Service feeder1Service;

  Feeder1Controller({required this.feeder1Service});

  void toggleFeeder() {
    _isFeeding.value = !_isFeeding.value;
    feeder1Service.setFeederStatus(_isFeeding.value ? 'start' : 'stop');
  }
}
