import 'package:flutter/material.dart';
import 'package:masjid/core/constants/app_colors.dart';
import 'package:masjid/core/extensions/extensions.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String label;
  final double height;

  CustomAppbar({required this.label, this.height = 100});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/masjid_t.jpg'),
          colorFilter: ColorFilter.mode(AppColors.cyan, BlendMode.overlay),
          fit: BoxFit.cover,
        ),
        color: AppColors.cyan,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 5, offset: Offset(0, 3)),
        ],
      ),
      child: SafeArea(
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
