import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sliding_switch/sliding_switch.dart';

import '../Api services/feeder1_control.dart';
import '../Api services/feeder2_controlapi.dart';
import '../Api services/tank_control.dart';
import '../controllers/feeder1_controller.dart';
import '../controllers/feeder2_controller.dart';
import '../controllers/tank_controller.dart';
import '../utils/dimensions.dart';
import '../widgets/big_text.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Feeder1Service feeder1Service;
  late Feeder2Service feeder2Service;
  late Feeder1Controller feeder1Controller;
  late Feeder2Controller feeder2Controller;

  late TankService tankService;
  late TankController tankController;

  @override
  void initState() {
    super.initState();
    // Initialize the services and controllers
    feeder1Service = Feeder1Service(baseUrl: 'http://127.0.0.1:8000');
    feeder2Service = Feeder2Service(baseUrl: 'http://127.0.0.1:8000');

    feeder1Controller = Get.put(
      Feeder1Controller(feeder1Service: feeder1Service),
      tag: 'feeder1',
    );
    feeder2Controller = Get.put(
      Feeder2Controller(feeder2Service: feeder2Service),
      tag: 'feeder2',
    );

    tankService = TankService(baseUrl: 'http://127.0.0.1:8000');
    tankController = Get.put(TankController(tankService: tankService));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(244, 243, 243, 1),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: Icon(Iconsax.textalign_left, color: Colors.black87),
              onPressed: () {},
            ),
            Container(
              // margin: EdgeInsets.only(right: 100),
              width: 50.0,
              height: 50.0,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: IconButton(
                    icon: Icon(
                      Icons.logout,
                      size: 30, // Adjust the size as needed
                      color: Colors.white, // Adjust the color as needed
                    ),
                    onPressed: () {
                      // Define the action when the button is pressed
                      print("Logout button pressed");
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(Dimensions.radius30),
                ),
              ),
              padding: EdgeInsets.all(Dimensions.width20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    margin: EdgeInsets.only(left: Dimensions.width20),
                    child: Text("Welcome"),
                  ),
                  SizedBox(height: Dimensions.height20),
                ],
              ),
            ),
            SizedBox(height: Dimensions.height15),
            Container(
              margin: EdgeInsets.only(
                right: Dimensions.width15,
                left: Dimensions.width20,
              ),
              padding: EdgeInsets.only(top: Dimensions.width10),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    offset: const Offset(1, 2),
                    blurRadius: 1,
                  ),
                ],
                color: Colors.white,
                borderRadius: BorderRadius.circular(Dimensions.radius20),
              ),
              width: double.maxFinite,

              child: Column(
                children: [
                  Center(child: Icon(Icons.garage, color: Colors.black87)),
                  SizedBox(height: Dimensions.height20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        padding: EdgeInsets.only(bottom: Dimensions.height10),
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Padding(
                            padding: EdgeInsets.all(Dimensions.height10),
                            child: Text(
                              'Operation Mode',
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: Dimensions.font20,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Container(
                      //   child: Obx(
                      //     () => SlidingSwitch(
                      //       value: switchController.isOn,
                      //       width: 150,
                      //       onChanged:
                      //           (bool value) => switchController.toggleSwitch(),
                      //       height: 35.0,
                      //       animationDuration: const Duration(
                      //         milliseconds: 400,
                      //       ),
                      //       onTap: () {},
                      //       onDoubleTap: () {},
                      //       onSwipe: () {},
                      //       textOff: "Human",
                      //       textOn: "Automate",
                      //       colorOn: const Color(0xffdc6c73),
                      //       colorOff: const Color(0xff6682c0),
                      //       background: const Color(0xffe4e5eb),
                      //       buttonColor: const Color(0xfff7f5f7),
                      //       inactiveColor: const Color(0xff636f7b),
                      //       contentSize: 13.5,
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: Dimensions.height15),

            Container(
              margin: EdgeInsets.only(right: Dimensions.width10),
              padding: EdgeInsets.only(top: Dimensions.height20),
              height: Dimensions.screenHeight / 3,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                // scrollDirection: Axis.horizontal,
                children: <Widget>[
                  Container(
                    margin: EdgeInsets.only(
                      right: Dimensions.width10,
                      left: Dimensions.width15,
                    ),
                    padding: EdgeInsets.only(top: Dimensions.height20),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.01),
                          offset: Offset(1, 2),
                          blurRadius: 1,
                        ),
                      ],
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(Dimensions.radius20),
                    ),
                    width: Dimensions.screenWidth / 2.4,
                    child: Column(
                      children: [
                        Center(child: Icon(Icons.menu, color: Colors.black87)),
                        SizedBox(height: Dimensions.height30),
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: Padding(
                            padding: EdgeInsets.all(Dimensions.height20),
                            child: Text(
                              'Feeder One',
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: Dimensions.font20,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          child: Obx(() {
                            final feeder1Controller =
                                Get.find<Feeder1Controller>(tag: 'feeder1');
                            return SlidingSwitch(
                              value: feeder1Controller.isFeeding,
                              width: 130,
                              onChanged: (bool value) {
                                feeder1Controller.toggleFeeder();
                              },
                              height: 39,
                              animationDuration: const Duration(
                                milliseconds: 400,
                              ),
                              onTap: () {},
                              onDoubleTap: () {},
                              onSwipe: () {},
                              textOff: "Stop",
                              textOn: "Start",
                              colorOn: const Color(0xffdc6c73),
                              colorOff: const Color(0xff6682c0),
                              background: const Color(0xffe4e5eb),
                              buttonColor: const Color(0xfff7f5f7),
                              inactiveColor: const Color(0xff636f7b),
                              contentSize: 13.5,
                            );
                          }),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    margin: EdgeInsets.only(
                      right: Dimensions.width10,
                      left: Dimensions.width15,
                    ),
                    padding: EdgeInsets.only(top: Dimensions.height20),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.01),
                          offset: Offset(1, 2),
                          blurRadius: 1,
                        ),
                      ],
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(Dimensions.radius20),
                    ),
                    width: Dimensions.screenWidth / 2.4,
                    child: Column(
                      children: [
                        Center(child: Icon(Icons.menu, color: Colors.black87)),
                        SizedBox(height: Dimensions.height30),
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: Padding(
                            padding: EdgeInsets.all(Dimensions.height20),
                            child: Text(
                              'Feeder Two',
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: Dimensions.font20,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          child: Obx(() {
                            final feeder2Controller =
                                Get.find<Feeder2Controller>(tag: 'feeder2');
                            return SlidingSwitch(
                              value: feeder2Controller.isFeeding,
                              width: 130,
                              onChanged: (bool value) {
                                feeder2Controller.toggleFeeder2();
                              },
                              height: 39,
                              animationDuration: const Duration(
                                milliseconds: 400,
                              ),
                              onTap: () {},
                              onDoubleTap: () {},
                              onSwipe: () {},
                              textOff: "Stop",
                              textOn: "Start",
                              colorOn: const Color(0xffdc6c73),
                              colorOff: const Color(0xff6682c0),
                              background: const Color(0xffe4e5eb),
                              buttonColor: const Color(0xfff7f5f7),
                              inactiveColor: const Color(0xff636f7b),
                              contentSize: 13.5,
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: Dimensions.height15),
            Container(
              margin: EdgeInsets.only(
                right: Dimensions.width15,
                left: Dimensions.width20,
              ),
              padding: const EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    offset: const Offset(1, 2),
                    blurRadius: 1,
                  ),
                ],
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              width: double.maxFinite,

              child: Column(
                children: [
                  Center(child: Icon(Icons.garage, color: Colors.black87)),
                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        padding: EdgeInsets.only(bottom: Dimensions.height10),
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Text(
                              'Tank Control',
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: Dimensions.font20,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        child: Obx(
                          () => SlidingSwitch(
                            value: tankController.isDispensing,
                            width: 130,
                            onChanged: (bool value) {
                              tankController.toggleTank();
                            },
                            height: 39,
                            animationDuration: const Duration(
                              milliseconds: 400,
                            ),
                            onTap: () {},
                            onDoubleTap: () {},
                            onSwipe: () {},
                            textOff: "Stop",
                            textOn: "Dispense",
                            colorOn: const Color(0xffdc6c73),
                            colorOff: const Color(0xff6682c0),
                            background: const Color(0xffe4e5eb),
                            buttonColor: const Color(0xfff7f5f7),
                            inactiveColor: const Color(0xff636f7b),
                            contentSize: 13.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: Dimensions.height20),
          ],
        ),
      ),
    );
  }
}
