import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_company/screens/DashBoard/Bookings/Bookings_Controller.dart';

class Bookings_Screen extends StatelessWidget {
  Bookings_Screen({super.key});

  final controller = Get.put(Bookings_Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bookings'),
      ),
      body: Center(
        child: Text('Bookings Screen'),
      ),
    );
  }
}
