import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_transfer_money/widget/money_transfer_appBar.dart';

class SelectCardPage extends StatelessWidget {
  SelectCardPage({super.key});

  @override
  final _formKey = GlobalKey<FormState>();
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size(double.infinity, 60),
          child: MoneyTransferAppbar(titil: 'Select a Card')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20,
              ),
              Text(
                'Available Balance',
                style: textTheme(context).titleMedium?.copyWith(
                    color: AppColor.appGreyColor.withOpacity(.75),
                    fontSize: 14,
                    fontWeight: FontWeight.w400),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                '\$2,85,856.20',
                style: textTheme(context).titleMedium?.copyWith(
                    color: colorScheme(context).secondary,
                    fontSize: 30,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'Please, enter the amount of money transfer in \nbelow field.',
                style: textTheme(context).titleMedium?.copyWith(
                    color: AppColor.appGreyColor.withOpacity(.75),
                    fontSize: 11,
                    fontWeight: FontWeight.w300),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'Enter Amount',
                style: textTheme(context).titleMedium?.copyWith(
                    color: colorScheme(context).secondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: 10,
              ),
              TextFormField(
                validator: (val) {
                  // validatePhoneNumber(val);
                },
                decoration: InputDecoration(
                    hintText: 'Rs. 56,000.00',
                    hintStyle: textTheme(context).bodyMedium?.copyWith(
                          color: AppColor.appGreyColor.withOpacity(.75),
                        ),
                    border: UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: colorScheme(context).secondary),
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: colorScheme(context).secondary),
                    ),
                    errorBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: colorScheme(context).error),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: colorScheme(context).secondary),
                    ),
                    disabledBorder: UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: colorScheme(context).secondary),
                    ),
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Container(
                        height: 15,
                        width: 15,
                        child: Icon(
                          Icons.check,
                          size: 10,
                          color: colorScheme(context).surface,
                        ),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: colorScheme(context).secondary,
                        ),
                      ),
                    )),
              ),
              SizedBox(
                height: 60,
              ),
              Center(
                child: CustomContainer(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {}
                  },
                  height: 60,
                  width: 153,
                  borderRadius: 20,
                  color: colorScheme(context).secondary,
                  child: Center(
                    child: Text(
                      'Next',
                      style: textTheme(context).bodyMedium?.copyWith(
                          color: colorScheme(context).surface,
                          fontSize: 18,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
