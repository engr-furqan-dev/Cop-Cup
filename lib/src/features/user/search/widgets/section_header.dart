import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final bool sortOptions;

  const SectionHeader({Key? key, required this.title, this.sortOptions = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<int> selectedKg = ValueNotifier<int>(1);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: textTheme(context).titleMedium?.copyWith(
                color: colorScheme(context).onSurface,
                fontWeight: FontWeight.w600,
              ),
        ),
        if (sortOptions)
          Container(
            height: 37,
            width: 115,
            decoration: BoxDecoration(
              color: colorScheme(context).surface,
              borderRadius: BorderRadius.circular(19),
              border: Border.all(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Sort by:",
                    style: textTheme(context).bodySmall?.copyWith(
                          color:
                              colorScheme(context).onSurface.withOpacity(0.5),
                        ),
                  ),
                ),
                SizedBox(width: 2),
                ValueListenableBuilder<int>(
                  valueListenable: selectedKg,
                  builder: (context, value, _) {
                    return Row(
                      children: [
                        DropdownButton<int>(
                          value: value,
                          icon: Icon(Icons.expand_more, size: 16),
                          underline: SizedBox(),
                          onChanged: (int? newValue) {
                            if (newValue != null) {
                              selectedKg.value = newValue;
                            }
                          },
                          items: List.generate(5, (index) => index + 1)
                              .map<DropdownMenuItem<int>>((int value) {
                            return DropdownMenuItem<int>(
                              value: value,
                              child: Text(
                                "$value kg",
                                style: textTheme(context).bodySmall?.copyWith(
                                      color: colorScheme(context)
                                          .onSurface
                                          .withOpacity(0.5),
                                    ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
      ],
    );
  }
}
