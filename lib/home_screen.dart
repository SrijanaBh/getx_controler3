import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_controler3/example_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ExampleController controller = Get.put(ExampleController());
  //bool notifications = false;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Text(
          'Ex3 on State Managment using Getx',
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Notifications",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              Obx(
                () => Switch(
                  value: controller.notifications.value,
                  onChanged: (value) {
                    //notifications=value;
                    //setState(() {});
                    controller.setNotifications(value);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
