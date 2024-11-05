// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Function()? onLeadingPressed;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.onLeadingPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: Text(
        title,
        style: textTheme(context).headlineSmall?.copyWith(
              fontSize: 18,
              color: colorScheme(context).onSurface,
              fontWeight: FontWeight.w500,
            ),
      ),
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back,
          color: colorScheme(context).onSurface,
        ),
        onPressed: onLeadingPressed,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(80);
}
