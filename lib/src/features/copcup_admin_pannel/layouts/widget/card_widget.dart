import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';

class StatusCardWidget extends StatelessWidget {
  final String? day;
  final String? amount;
  final String? lastAmount;
  final VoidCallback? onTap;
  final double? dayTextSize;
  final double? amountTextSize;
  final double? lastAmountSize;

  final double? width;
  StatusCardWidget(
      {super.key,
      this.day,
      this.amount,
      this.lastAmount,
      this.onTap,
      this.width,
      this.dayTextSize,
      this.amountTextSize,
      this.lastAmountSize});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;

    return CustomContainer(
      borderWidth: 1,
      onTap: onTap,
      width: width ?? m.width * 0.27,
      borderRadius: 6,
      borderColor: colorScheme(context).onSurface.withOpacity(.10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              day ?? 'Day',
              style: textTheme(context).bodySmall?.copyWith(
                  fontSize: dayTextSize,
                  color: colorScheme(context).onSurface.withOpacity(.5)),
            ),
            SizedBox(
              height: 5,
            ),
            Text(
              amount ?? '\$500',
              style: textTheme(context).bodySmall?.copyWith(
                  color: colorScheme(context).onSurface,
                  fontSize: amountTextSize ?? m.width * 0.0135,
                  fontWeight: FontWeight.w600),
            ),
            Text(
              lastAmount ?? '+\$50',
              style: textTheme(context).bodySmall?.copyWith(
                  color: colorScheme(context).onSurface,
                  fontSize: lastAmountSize ?? m.width * 0.01,
                  fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ),
    );
  }
}
