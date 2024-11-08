// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? action;
  final Function()? onLeadingPressed;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.action,
    this.onLeadingPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: AppBar(
        forceMaterialTransparency: true,
        automaticallyImplyLeading: false,
        title: Text(
          title,
          style: textTheme(context).headlineSmall?.copyWith(
                fontSize: 21,
                color: colorScheme(context).onSurface,
                fontWeight: FontWeight.w600,
              ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: colorScheme(context).onSurface,
          ),
          onPressed: onLeadingPressed,
        ),
        actions: action != null ? [action!] : null,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(80);
}
