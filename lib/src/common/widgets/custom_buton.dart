// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final VoidCallback onPressed;
  final double height;
  final Color? arrowCircleColor;
  final Color? iconColor;

  const CustomButton({
    this.iconColor,
    this.arrowCircleColor,
    Key? key,
    required this.text,
    this.backgroundColor,
    this.textColor = Colors.white,
    required this.onPressed,
    this.height = 65.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SizedBox(
          width: double.infinity,
          height: height,
          child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: backgroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.0),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 40,
                  ),
                  Text(text,
                      style: textTheme(context).titleMedium?.copyWith(
                          color: colorScheme(context).surface,
                          fontWeight: FontWeight.w600)),
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: arrowCircleColor,
                    child: Icon(
                      Icons.arrow_forward,
                      color: iconColor,
                      size: 24.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
