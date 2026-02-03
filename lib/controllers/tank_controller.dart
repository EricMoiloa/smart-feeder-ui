import 'package:get/get.dart';
import '../Api services/tank_control.dart';

class TankController extends GetxController {
  final _isDispensing = false.obs;

  bool get isDispensing => _isDispensing.value;

  final TankService tankService;

  TankController({required this.tankService});

  void toggleTank() {
    _isDispensing.value = !_isDispensing.value;
    tankService.setTankStatus(_isDispensing.value ? 'dispense' : 'stop');
  }
}
