import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ptjarena/apps/modules/productlist/view/productlistview.dart';
import '../controller/bottomnavigationcontroller.dart';

class BottomNavView extends GetView<BottomNavController> {
  BottomNavView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return _pages[controller.selectedIndex.value];
      }),
      bottomNavigationBar: Obx(() {
        return Container(
          color: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(Icons.home, "Home", 0),
              _navItem(Icons.search, "", 1),
              _navItem(Icons.grid_view, "", 2),
              _navItem(Icons.shopping_cart, "", 3),
              _navItem(Icons.person, "", 4),
            ],
          ),
        );
      }),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    return GestureDetector(
      onTap: () => controller.changeIndex(index),
      child: Obx(() {
        bool isSelected = controller.selectedIndex.value == index;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.orange : Colors.white,
              size: 26,
            ),
            if (label.isNotEmpty)
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.orange : Colors.white,
                  fontSize: 12,
                ),
              ),
          ],
        );
      }),
    );
  }

  final List<Widget> _pages = [
    Productlistview(),
    Center(child: Text("Search")),
    Center(child: Text("Grid")),
    Center(child: Text("Cart")),
    Center(child: Text("Profile")),
  ];
}