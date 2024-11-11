import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';

class SellerMaximumOrderPage extends StatelessWidget {
  SellerMaximumOrderPage({super.key});
  TextEditingController orderLimitController = TextEditingController();
  @override
  final _formKey = GlobalKey<FormState>();
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Maximum Order Limit',
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.0),
                  child: Text('Set up your maximum orders limit..',
                      style: textTheme(context).labelLarge?.copyWith(
                          color: AppColor.appGreyColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          letterSpacing: 0)),
                ),
              ),
              SizedBox(
                height: 60,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.0),
                  child: Text(
                    'Orders Limit',
                    style: textTheme(context).titleSmall?.copyWith(
                        color: colorScheme(context).onSurface,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              CustomTextFormField(
                validator: (val) {
                  if (val!.isEmpty) {
                    return 'please enter at least one item';
                  }
                },
                borderRadius: 12,
                hint: '200',
                keyboardType: TextInputType.number,
                hintColor: AppColor.appGreyColor.withOpacity(.7),
                controller: orderLimitController,
                contentPadding:
                    EdgeInsets.symmetric(vertical: 18, horizontal: 10),
                borderColor: AppColor.appGreyColor.withOpacity(.15),
                focusBorderColor: AppColor.appGreyColor.withOpacity(.15),
                fillColor: colorScheme(context).surface,
                filled: true,
              ),
              SizedBox(
                height: 70,
              ),
              CustomButton(
                text: 'Save',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    context.pushNamed(AppRoute.sellerBottomBar);
                  }
                },
                boxShadow: [
                  BoxShadow(
                      color: colorScheme(context).onSurface.withOpacity(.3),
                      offset: Offset(1, 2),
                      blurRadius: 8)
                ],
                backgroundColor: colorScheme(context).secondary,
                arrowCircleColor: colorScheme(context).surface,
                iconColor: colorScheme(context).secondary,
              )
            ],
          ),
        ),
      ),
    );
  }
}
