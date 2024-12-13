import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/model/setting_model.dart';
import 'package:go_router/go_router.dart';

// ignore: must_be_immutable
class TabletPromoPage extends StatefulWidget {
  TabletPromoPage({super.key});

  @override
  State<TabletPromoPage> createState() => _TabletPromoPageState();
}

class _TabletPromoPageState extends State<TabletPromoPage> {
  TextEditingController promoCodeCtrl = TextEditingController();

  TextEditingController maximunUsageCtrl = TextEditingController();

  TextEditingController selectCategoryCtrl = TextEditingController();

  TextEditingController expireDateCtrl = TextEditingController();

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
                                                            m.width * 0.025,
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
                                                      fontSize: m.width * 0.02,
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
                                                hintSize: 12,
                                                filled: true,
                                                textStyle: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color:
                                                          colorScheme(context)
                                                              .onSurface,
                                                      fontSize: m.width * 0.02,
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
                                                      fontSize: m.width * 0.02,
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
                                                hintSize: 12,
                                                filled: true,
                                                textStyle: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color:
                                                          colorScheme(context)
                                                              .onSurface,
                                                    ),
                                              ),
                                              SizedBox(height: 20),
                                              Text(
                                                'Select Category',
                                                style: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color: AppColor
                                                          .adminSettingColor,
                                                      fontSize: m.width * 0.02,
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
                                                hintSize: 12,
                                                filled: true,
                                                textStyle: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color:
                                                          colorScheme(context)
                                                              .onSurface,
                                                    ),
                                              ),
                                              SizedBox(height: 20),
                                              Text(
                                                'Set Expiry Date',
                                                style: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color: AppColor
                                                          .adminSettingColor,
                                                      fontSize: m.width * 0.02,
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
                                                hintSize: 12,
                                                filled: true,
                                                textStyle: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                        color:
                                                            colorScheme(context)
                                                                .onSurface,
                                                        fontSize:
                                                            m.width * .02),
                                              ),
                                              SizedBox(height: 30),
                                              Center(
                                                child: CustomContainer(
                                                  onTap: () {
                                                    if (_formkey.currentState!
                                                        .validate()) {
                                                      setState(() {
                                                        adminCouponList.add(
                                                          AdimPromoCodeModel(
                                                            image: AppImages
                                                                .adminStarIcon,
                                                            couponNumber:
                                                                promoCodeCtrl
                                                                    .text,
                                                            endTime:
                                                                expireDateCtrl
                                                                    .text,
                                                            usageCount:
                                                                maximunUsageCtrl
                                                                    .text,
                                                          ),
                                                        );
                                                      });

                                                      Navigator.pop(context);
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
                                                                m.width * 0.02,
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

                  // showDialog(
                  //   context: context,
                  //   builder: (context) => Scaffold(
                  //     body: Center(
                  //         child: CustomContainer(
                  //       width: m.width * 0.4,
                  //       height: m.height * 0.8,
                  //       color: colorScheme(context).surface,
                  //       borderRadius: 20,
                  //       child: Padding(
                  //         padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  //         child: SingleChildScrollView(
                  //           child: Form(
                  //             key: _formkey,
                  //             child: Column(
                  //               crossAxisAlignment: CrossAxisAlignment.start,
                  //               mainAxisSize: MainAxisSize.min,
                  //               children: [
                  //                 SizedBox(
                  //                   height: 15,
                  //                 ),
                  //                 Center(
                  //                   child: Text(
                  //                     'Generate A  New Promo Code',
                  //                     style: textTheme(context)
                  //                         .bodyMedium
                  //                         ?.copyWith(
                  //                             color: colorScheme(context)
                  //                                 .onSurface,
                  //                             fontSize: m.width * 0.015,
                  //                             fontWeight: FontWeight.w700),
                  //                   ),
                  //                 ),
                  //                 SizedBox(
                  //                   height: 20,
                  //                 ),
                  //                 Text(
                  //                   'Promo Code Name',
                  //                   style: textTheme(context)
                  //                       .bodySmall
                  //                       ?.copyWith(
                  //                           color: AppColor.adminSettingColor,
                  //                           fontSize: m.width * 0.014),
                  //                 ),
                  //                 SizedBox(
                  //                   height: 10,
                  //                 ),
                  //                 CustomTextFormField(
                  //                   autoValidateMode:
                  //                       AutovalidateMode.onUserInteraction,
                  //                   validator: (value) {
                  //                     if (value!.isEmpty) {
                  //                       return 'Please enter the coupon name';
                  //                     } else {
                  //                       return null;
                  //                     }
                  //                   },
                  //                   controller: promoCodeCtrl,
                  //                   borderColor: Colors.transparent,
                  //                   fillColor: AppColor.adminTextFieldColor,
                  //                   borderRadius: 4,
                  //                   hint: 'Enter promo code name',
                  //                   hintSize: 12,
                  //                   filled: true,
                  //                   textStyle: textTheme(context)
                  //                       .bodySmall
                  //                       ?.copyWith(
                  //                           color:
                  //                               colorScheme(context).onSurface,
                  //                           fontSize: m.width * 0.014),
                  //                 ),
                  //                 SizedBox(
                  //                   height: 20,
                  //                 ),
                  //                 Text(
                  //                   'Maximum Usage Count',
                  //                   style: textTheme(context)
                  //                       .bodySmall
                  //                       ?.copyWith(
                  //                           color: AppColor.adminSettingColor,
                  //                           fontSize: m.width * 0.014),
                  //                 ),
                  //                 SizedBox(
                  //                   height: 10,
                  //                 ),
                  //                 CustomTextFormField(
                  //                   autoValidateMode:
                  //                       AutovalidateMode.onUserInteraction,
                  //                   validator: (value) {
                  //                     if (value!.isEmpty) {
                  //                       return 'Please enter the usage amount';
                  //                     } else {
                  //                       return null;
                  //                     }
                  //                   },
                  //                   controller: maximunUsageCtrl,
                  //                   borderColor: Colors.transparent,
                  //                   fillColor: AppColor.adminTextFieldColor,
                  //                   borderRadius: 4,
                  //                   hint: 'Enter Number',
                  //                   hintSize: 12,
                  //                   filled: true,
                  //                   textStyle: textTheme(context)
                  //                       .bodySmall
                  //                       ?.copyWith(
                  //                           color:
                  //                               colorScheme(context).onSurface,
                  //                           fontSize: m.width * 0.014),
                  //                 ),
                  //                 SizedBox(
                  //                   height: 20,
                  //                 ),
                  //                 Text(
                  //                   'Select Category',
                  //                   style: textTheme(context)
                  //                       .bodySmall
                  //                       ?.copyWith(
                  //                           color: AppColor.adminSettingColor,
                  //                           fontSize: m.width * 0.014),
                  //                 ),
                  //                 SizedBox(
                  //                   height: 10,
                  //                 ),
                  //                 CustomTextFormField(
                  //                   autoValidateMode:
                  //                       AutovalidateMode.onUserInteraction,
                  //                   validator: (value) {
                  //                     if (value!.isEmpty) {
                  //                       return 'Please select a category';
                  //                     } else {
                  //                       return null;
                  //                     }
                  //                   },
                  //                   controller: selectCategoryCtrl,
                  //                   borderColor: Colors.transparent,
                  //                   fillColor: AppColor.adminTextFieldColor,
                  //                   borderRadius: 4,
                  //                   hint:
                  //                       'Choose where the promo code can be applied',
                  //                   hintSize: 12,
                  //                   filled: true,
                  //                   textStyle: textTheme(context)
                  //                       .bodySmall
                  //                       ?.copyWith(
                  //                           color:
                  //                               colorScheme(context).onSurface,
                  //                           fontSize: m.width * 0.014),
                  //                 ),
                  //                 SizedBox(
                  //                   height: 20,
                  //                 ),
                  //                 Text(
                  //                   'Set Expiry Date',
                  //                   style: textTheme(context)
                  //                       .bodySmall
                  //                       ?.copyWith(
                  //                           color: AppColor.adminSettingColor,
                  //                           fontSize: m.width * 0.014),
                  //                 ),
                  //                 SizedBox(
                  //                   height: 10,
                  //                 ),
                  //                 CustomTextFormField(
                  //                   autoValidateMode:
                  //                       AutovalidateMode.onUserInteraction,
                  //                   validator: (value) {
                  //                     if (value!.isEmpty) {
                  //                       return 'Please enter the expire date';
                  //                     } else {
                  //                       return null;
                  //                     }
                  //                   },
                  //                   controller: expireDateCtrl,
                  //                   borderColor: Colors.transparent,
                  //                   fillColor: AppColor.adminTextFieldColor,
                  //                   borderRadius: 4,
                  //                   hint:
                  //                       'Set the expiry date for the promo code',
                  //                   hintSize: 12,
                  //                   filled: true,
                  //                   textStyle: textTheme(context)
                  //                       .bodySmall
                  //                       ?.copyWith(
                  //                           color:
                  //                               colorScheme(context).onSurface,
                  //                           fontSize: 14),
                  //                 ),
                  //                 SizedBox(
                  //                   height: 30,
                  //                 ),
                  //                 Center(
                  //                   child: CustomContainer(
                  //                     onTap: () {
                  //                       if (_formkey.currentState!.validate()) {
                  //                         setState(() {
                  //                           adminCouponList
                  //                               .add(AdimPromoCodeModel(
                  //                             image: AppImages.adminStarIcon,
                  //                             couponNumber: promoCodeCtrl.text,
                  //                             endTime: expireDateCtrl.text,
                  //                             usageCount: maximunUsageCtrl.text,
                  //                           ));
                  //                         });

                  //                         context.pop();
                  //                       }
                  //                     },
                  //                     borderRadius: 100,
                  //                     width: m.width * 0.3,
                  //                     color: colorScheme(context).secondary,
                  //                     padding:
                  //                         EdgeInsets.symmetric(vertical: 10),
                  //                     child: Center(
                  //                       child: Text(
                  //                         'Generate',
                  //                         style: textTheme(context)
                  //                             .bodySmall
                  //                             ?.copyWith(
                  //                                 color: colorScheme(context)
                  //                                     .surface,
                  //                                 fontSize: m.width * 0.014,
                  //                                 fontWeight: FontWeight.w600),
                  //                       ),
                  //                     ),
                  //                   ),
                  //                 )
                  //               ],
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //     )),
                  //   ),
                  // );
                },
                color: colorScheme(context).secondary,
                borderRadius: 100,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 7),
                child: Text(
                  'Generate New Promo Code',
                  style: textTheme(context).bodySmall?.copyWith(
                      color: colorScheme(context).surface,
                      fontWeight: FontWeight.w600,
                      fontSize: m.width * 0.012),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(
                child: ListView.builder(
              itemCount: adminCouponList.length,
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
                            adminCouponList[index].image,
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
                            adminCouponList[index].couponNumber,
                            style: textTheme(context).bodySmall?.copyWith(
                                color: colorScheme(context).onSurface,
                                fontSize: m.width * 0.0145,
                                fontWeight: FontWeight.w600),
                          ),
                          Text(
                            adminCouponList[index].endTime,
                            style: textTheme(context).bodySmall?.copyWith(
                                color: colorScheme(context)
                                    .onSurface
                                    .withOpacity(.5),
                                fontSize: m.width * 0.012),
                          )
                        ],
                      ),
                      Spacer(),
                      Text(
                        'Usage Count: ${adminCouponList[index].usageCount}',
                        style: textTheme(context).bodyMedium?.copyWith(
                            color: colorScheme(context).onSurface,
                            fontWeight: FontWeight.w600,
                            fontSize: m.width * 0.0145),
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
            ))
          ],
        ),
      ),
    );
  }
}
