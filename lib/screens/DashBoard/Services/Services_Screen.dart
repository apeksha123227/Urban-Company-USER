import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_company/screens/DashBoard/Services/Services_Controller.dart';

class Services_Screen extends StatelessWidget {
  Services_Screen({super.key});

  final controller = Get.put(Services_Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Services'),
      ),
      body: Center(
        child: Text('Services Screen'),
      ),
    );
  }
}
