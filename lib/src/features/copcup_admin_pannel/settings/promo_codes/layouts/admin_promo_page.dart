import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/settings/promo_codes/controller/promo_code_controller.dart';
import 'package:provider/provider.dart';

class AdminPromoPage extends StatefulWidget {
  AdminPromoPage({super.key});

  @override
  State<AdminPromoPage> createState() => _AdminPromoPageState();
}

class _AdminPromoPageState extends State<AdminPromoPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getpromoCodes();
    });

    super.initState();
  }

  getpromoCodes() async {
    final provider = Provider.of<PromoCodeController>(context, listen: false);
    await provider.getpromoCodes();
    print(provider.promoCodeList);
  }

  TextEditingController promoCodeCtrl = TextEditingController();

  TextEditingController maximunUsageCtrl = TextEditingController();

  TextEditingController selectCategoryCtrl = TextEditingController();

  TextEditingController expireDateCtrl = TextEditingController();
  final PromoCodeController promoCodeController = PromoCodeController();
  final _formkey = GlobalKey<FormState>();

  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return SizedBox(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          children: [
            SizedBox(
              height: 10,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: CustomContainer(
                onTap: () {
                  showDialog(
                    context: context,
                    barrierDismissible: true,
                    builder: (context) => GestureDetector(
                      onTap: () {
                        // Close the dialog when tapping outside of it
                        Navigator.of(context).pop();
                      },
                      child: Center(
                        child: Dialog(
                          backgroundColor: Colors.transparent,
                          child: GestureDetector(
                            onTap: () {
                              // Prevent dialog close when tapping inside the dialog
                            },
                            child: SizedBox(
                              width: m.width * 0.8,
                              height: m.height * 0.8,
                              child: Scaffold(
                                backgroundColor: Colors.transparent,
                                body: Center(
                                  child: CustomContainer(
                                    width: m.width * 0.8,
                                    height: m.height * 0.8,
                                    color: colorScheme(context).surface,
                                    borderRadius: 20,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 25.0, vertical: 10),
                                      child: SingleChildScrollView(
                                        child: Form(
                                          key: _formkey,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              SizedBox(height: 15),
                                              Center(
                                                child: Text(
                                                  'Generate A New Promo Code',
                                                  style: textTheme(context)
                                                      .bodyMedium
                                                      ?.copyWith(
                                                        color:
                                                            colorScheme(context)
                                                                .onSurface,
                                                        fontSize:
                                                            m.width * 0.02,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                ),
                                              ),
                                              SizedBox(height: 20),
                                              Text(
                                                'Promo Code Name',
                                                style: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color: AppColor
                                                          .adminSettingColor,
                                                      fontSize: m.width * 0.012,
                                                    ),
                                              ),
                                              SizedBox(height: 10),
                                              CustomTextFormField(
                                                autoValidateMode:
                                                    AutovalidateMode
                                                        .onUserInteraction,
                                                validator: (value) {
                                                  if (value!.isEmpty) {
                                                    return 'Please enter the coupon name';
                                                  } else {
                                                    return null;
                                                  }
                                                },
                                                controller: promoCodeCtrl,
                                                borderColor: Colors.transparent,
                                                fillColor: AppColor
                                                    .adminTextFieldColor,
                                                borderRadius: 4,
                                                hint: 'Enter promo code name',
                                                hintSize: m.width * 0.012,
                                                filled: true,
                                                textStyle: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color:
                                                          colorScheme(context)
                                                              .onSurface,
                                                      fontSize: m.width * 0.012,
                                                    ),
                                              ),
                                              SizedBox(height: 20),
                                              Text(
                                                'Maximum Usage Count',
                                                style: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color: AppColor
                                                          .adminSettingColor,
                                                      fontSize: m.width * 0.012,
                                                    ),
                                              ),
                                              SizedBox(height: 10),
                                              CustomTextFormField(
                                                autoValidateMode:
                                                    AutovalidateMode
                                                        .onUserInteraction,
                                                validator: (value) {
                                                  if (value!.isEmpty) {
                                                    return 'Please enter the usage amount';
                                                  } else {
                                                    return null;
                                                  }
                                                },
                                                controller: maximunUsageCtrl,
                                                borderColor: Colors.transparent,
                                                fillColor: AppColor
                                                    .adminTextFieldColor,
                                                borderRadius: 4,
                                                hint: 'Enter Number',
                                                hintSize: m.width * 0.012,
                                                filled: true,
                                                textStyle: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                        color:
                                                            colorScheme(context)
                                                                .onSurface,
                                                        fontSize:
                                                            m.width * 0.012),
                                              ),
                                              SizedBox(height: 20),
                                              Text(
                                                'Select Category',
                                                style: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color: AppColor
                                                          .adminSettingColor,
                                                      fontSize: m.width * 0.012,
                                                    ),
                                              ),
                                              SizedBox(height: 10),
                                              CustomTextFormField(
                                                autoValidateMode:
                                                    AutovalidateMode
                                                        .onUserInteraction,
                                                validator: (value) {
                                                  if (value!.isEmpty) {
                                                    return 'Please select a category';
                                                  } else {
                                                    return null;
                                                  }
                                                },
                                                controller: selectCategoryCtrl,
                                                borderColor: Colors.transparent,
                                                fillColor: AppColor
                                                    .adminTextFieldColor,
                                                borderRadius: 4,
                                                hint:
                                                    'Choose where the promo code can be applied',
                                                hintSize: m.width * 0.012,
                                                filled: true,
                                                textStyle: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                        color:
                                                            colorScheme(context)
                                                                .onSurface,
                                                        fontSize:
                                                            m.width * 0.012),
                                              ),
                                              SizedBox(height: 20),
                                              Text(
                                                'Set Expiry Date',
                                                style: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color: AppColor
                                                          .adminSettingColor,
                                                      fontSize: m.width * 0.012,
                                                    ),
                                              ),
                                              SizedBox(height: 10),
                                              CustomTextFormField(
                                                autoValidateMode:
                                                    AutovalidateMode
                                                        .onUserInteraction,
                                                validator: (value) {
                                                  if (value!.isEmpty) {
                                                    return 'Please enter the expire date';
                                                  } else {
                                                    return null;
                                                  }
                                                },
                                                controller: expireDateCtrl,
                                                borderColor: Colors.transparent,
                                                fillColor: AppColor
                                                    .adminTextFieldColor,
                                                borderRadius: 4,
                                                hint:
                                                    'Set the expiry date for the promo code',
                                                hintSize: m.width * 0.012,
                                                filled: true,
                                                textStyle: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                        color:
                                                            colorScheme(context)
                                                                .onSurface,
                                                        fontSize:
                                                            m.width * .012),
                                              ),
                                              SizedBox(height: 30),
                                              Center(
                                                child: CustomContainer(
                                                  onTap: () async {
                                                    if (_formkey.currentState!
                                                        .validate()) {
                                                      bool success = await promoCodeController
                                                          .createPromoCodes(
                                                              code_name:
                                                                  promoCodeCtrl
                                                                      .text,
                                                              expiry:
                                                                  expireDateCtrl
                                                                      .text,
                                                              max_limit:
                                                                  maximunUsageCtrl
                                                                      .text,
                                                              category:
                                                                  selectCategoryCtrl
                                                                      .text);
                                                      if (success) {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                              content: Text(
                                                                  "Promo Code created Succesfully")),
                                                        );
                                                      } else {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                              content: Text(
                                                                  "Failed to create Promo code")),
                                                        );
                                                      }
                                                    }
                                                  },
                                                  borderRadius: 100,
                                                  width: m.width * 0.5,
                                                  color: colorScheme(context)
                                                      .secondary,
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 10),
                                                  child: Center(
                                                    child: Text(
                                                      'Generate',
                                                      style: textTheme(context)
                                                          .bodySmall
                                                          ?.copyWith(
                                                            color: colorScheme(
                                                                    context)
                                                                .surface,
                                                            fontSize:
                                                                m.width * 0.012,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
                color: colorScheme(context).secondary,
                borderRadius: 100,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 7),
                child: Text(
                  'Generate New Promo Code',
                  style: textTheme(context).bodySmall?.copyWith(
                      color: colorScheme(context).surface,
                      fontWeight: FontWeight.w600,
                      fontSize: m.width * 0.01),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(child: Consumer<PromoCodeController>(
                builder: (context, provider, child) {
              if (provider.isPromoCodesLoading) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }
              return ListView.builder(
                itemCount: provider.promoCodeList.length,
                itemBuilder: (context, index) => Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor:
                              colorScheme(context).onSurface.withOpacity(.05),
                          child: Center(
                            child: Image.asset(
                              AppImages.adminGiftIcon,
                              height: 18,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              provider.promoCodeList.first.codeName!,
                              style: textTheme(context).bodySmall?.copyWith(
                                  color: colorScheme(context).onSurface,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 17),
                            ),
                            Text(
                              'Valid until :${provider.promoCodeList.first.expiry!}',
                              style: textTheme(context).bodySmall?.copyWith(
                                  color: colorScheme(context)
                                      .onSurface
                                      .withOpacity(.5),
                                  fontSize: 12),
                            )
                          ],
                        ),
                        Spacer(),
                        Text(
                          'Usage Count :${provider.promoCodeList.first.maxLimit.toString()}',
                          style: textTheme(context).bodyMedium?.copyWith(
                              color: colorScheme(context).onSurface,
                              fontWeight: FontWeight.w600,
                              fontSize: 17),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Divider(
                      color: AppColor.adminSettingColor.withOpacity(.1),
                    )
                  ],
                ),
              );
            })),
          ],
        ),
      ),
    );
  }
}
