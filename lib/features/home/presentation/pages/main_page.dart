import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:masjid/core/constants/app_colors.dart';
import '../controllers/nav_controller.dart';
import 'home.dart';

class MainPage extends StatelessWidget {
  final NavController controller = Get.put(NavController());

  final List<Widget> pages = [Home()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => pages[controller.selectedIndex.value]),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          selectedItemColor: AppColors.cyan,
          currentIndex: controller.selectedIndex.value,
          onTap: controller.changeIndex,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.folder_copy), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
          ],
        ),
      ),
    );
  }
}
