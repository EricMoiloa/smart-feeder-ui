import 'package:get/get.dart';
import '../Api services/feeder2_controlapi.dart';

class Feeder2Controller extends GetxController {
  final _isFeeding = false.obs;

  bool get isFeeding => _isFeeding.value;

  final Feeder2Service feeder2Service;

  Feeder2Controller({required this.feeder2Service});

  void toggleFeeder2() {
    _isFeeding.value = !_isFeeding.value;
    feeder2Service.setFeeder2Status(_isFeeding.value ? 'start' : 'stop');
  }
}
