import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    Key? key,
    required this.title,
    required this.onPressed,
    this.foregroundColor = AppColors.white,
    this.style,
  }) : super(key: key);

  final String title;
  final VoidCallback? onPressed;
  final Color foregroundColor;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextButton(
        style: TextButton.styleFrom(
          foregroundColor: foregroundColor,
          backgroundColor: AppColors.cyan,
          textStyle: Theme.of(context).textTheme.labelLarge!.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.normal,
          ),
        ),
        onPressed: onPressed,
        child: Text(title, style: style),
      ),
    );
  }
}
