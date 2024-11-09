import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_home/pages/responsible_chat_page.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_home/widgets/check_box.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_home/widgets/custom_check_box.dart';

class RefundItems extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(4, (index) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                children: [
                  CustomCheckbox(index: index),
                  SizedBox(width: 10),
                  Text(
                    "Burger - \$25.00",
                    style: textTheme(context).labelMedium?.copyWith(
                        color: colorScheme(context).onSurface,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              SizedBox(
                width: 10,
              ),
              Row(
                children: [
                  CheckWidget(selectedindex: index),
                  SizedBox(width: 10),
                  Text(
                    "Burger - \$25.00",
                    style: textTheme(context).labelMedium?.copyWith(
                        color: colorScheme(context).onSurface,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }
}
