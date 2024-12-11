import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';

Widget richText(context, double fontsize) {
  var m = MediaQuery.of(context).size;
  return RichText(
      text: TextSpan(
    children: [
      TextSpan(
        text: 'Agree to our',
        style: textTheme(context).bodySmall?.copyWith(
            color: colorScheme(context).surface,
            fontSize: fontsize,
            fontWeight: FontWeight.w400),
      ),
      TextSpan(
        text: 'Terms of use',
        style: textTheme(context).bodySmall?.copyWith(
            color: colorScheme(context).surface,
            decoration: TextDecoration.underline,
            decorationColor: colorScheme(context).surface,
            fontSize: fontsize,
            fontWeight: FontWeight.w400),
      ),
      TextSpan(
        text: 'and',
        style: textTheme(context).bodySmall?.copyWith(
            color: colorScheme(context).surface,
            fontSize: fontsize,
            fontWeight: FontWeight.w400),
      ),
      TextSpan(
        text: 'Privacy Policy',
        style: textTheme(context).bodySmall?.copyWith(
            decoration: TextDecoration.underline,
            decorationColor: colorScheme(context).surface,
            color: colorScheme(context).surface,
            fontSize: fontsize,
            fontWeight: FontWeight.w400),
      ),
    ],
  ));
}

String? passWordValidation(value) {
  if (value == null || value.trim().isEmpty) {
    return 'Please enter your password'; // Message for empty password
  }
  if (value.length < 8) {
    return 'Use 8 or more characters with a mix of letters, numbers & symbols'; // Message for minimum length
  }
  if (!RegExp(r'[A-Z]').hasMatch(value)) {
    return 'Use 8 or more characters with a mix of letters, numbers & symbols'; // Message for missing uppercase
  }
  if (!RegExp(r'[a-z]').hasMatch(value)) {
    return 'Use 8 or more characters with a mix of letters, numbers & symbols'; // Message for missing lowercase
  }
  if (!RegExp(r'[0-9]').hasMatch(value)) {
    return 'Use 8 or more characters with a mix of letters, numbers & symbols'; // Message for missing number
  }
}
