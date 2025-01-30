import 'dart:developer';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/common/utils/validations.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/create_category/controller/create_category_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/create_category/create_category_repository/create_category_repository.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class MangaeCategoryMobileLayout extends StatelessWidget {
  MangaeCategoryMobileLayout({super.key});

  TextEditingController nameCtrl = TextEditingController(text: 'evet name');
  TextEditingController categoryDetailCtrl =
      TextEditingController(text: 'sdsadas');

  TextEditingController statusCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    final provider = Provider.of<CreateCategoryController>(context);
    return Expanded(
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Category  picture',
                style: textTheme(context).bodySmall?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(.5),
                    fontSize: m.width * 0.025,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: 20,
              ),
              DottedBorder(
                borderType: BorderType.RRect,
                radius: Radius.circular(18),
                dashPattern: [8, 4],
                strokeWidth: 1,
                child: Consumer<CreateCategoryController>(
                  builder: (context, value, child) => CustomContainer(
                    borderRadius: 18,
                    onTap: () {
                      value.pickImage();
                      log('--------');
                    },
                    height: m.height * 0.15,
                    width: 120,
                    color: Color(0xffEDF2F6),
                    image: value.image != null
                        ? DecorationImage(
                            image: MemoryImage(value.image!), fit: BoxFit.cover)
                        : null,
                    // borderColor: AppColor.adminSettingColor,
                    child: value.image != null
                        ? SizedBox()
                        : GestureDetector(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                SvgPicture.asset(
                                  AppIcons.adminGalleryIcon,
                                  height: 20,
                                ),
                                Text(
                                  'Upload your\nphoto',
                                  textAlign: TextAlign.center,
                                  style: textTheme(context).bodySmall?.copyWith(
                                      color: AppColor.adminSettingColor,
                                      fontSize: m.width * 0.02),
                                )
                              ],
                            ),
                          ),
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Divider(
                color: Color(0xffEDF2F6),
                thickness: 1.2,
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                'Category name',
                style: textTheme(context).bodySmall?.copyWith(
                    color: AppColor.adminSettingColor,
                    fontSize: m.width * 0.025),
              ),
              SizedBox(
                height: 20,
              ),
              CustomTextFormField(
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validationType: ValidationType.name,
                controller: nameCtrl,
                borderColor: Colors.transparent,
                fillColor: AppColor.adminTextFieldColor,
                borderRadius: 4,
                hint: 'Please enter your Category full name',
                hintSize: 12,
                filled: true,
                textStyle: textTheme(context).bodySmall?.copyWith(
                    color: colorScheme(context).onSurface, fontSize: 14),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'Category Details',
                style: textTheme(context).bodySmall?.copyWith(
                    color: AppColor.adminSettingColor,
                    fontSize: m.width * 0.025),
              ),
              SizedBox(
                height: 20,
              ),
              CustomTextFormField(
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) => Validation.fieldValidation(
                    value, 'Please enter category details'),
                controller: categoryDetailCtrl,
                borderColor: Colors.transparent,
                fillColor: AppColor.adminTextFieldColor,
                maxline: 6,
                borderRadius: 4,
                hint: 'Write your Category details...',
                hintSize: 12,
                filled: true,
                textStyle: textTheme(context).bodySmall?.copyWith(
                    color: colorScheme(context).onSurface, fontSize: 14),
              ),
              SizedBox(
                height: 30,
              ),
              CustomContainer(
                onTap: () async {
                  await CreateCategoryRepository.getCategoryData();
                },
                width: double.infinity,
                color: colorScheme(context).surface,
                borderRadius: 100,
                borderColor: colorScheme(context).secondary,
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Center(
                    child: Text(
                  'Cancel',
                  style: textTheme(context).bodySmall?.copyWith(
                      color: colorScheme(context).secondary,
                      fontSize: m.width * 0.025),
                )),
              ),
              SizedBox(
                height: 15,
              ),
              CustomContainer(
                onTap: () async {
                  if (_formKey.currentState!.validate()) {
                    if (provider.image == null) {
                      showSnackbar(message: 'category image is required');
                    } else {
                      await CreateCategoryRepository.createEventCatrgory(
                          categoryName: nameCtrl.text, image: provider.image!);
                      log('---------done---------');
                    }
                  }
                },
                width: double.infinity,
                color: colorScheme(context).secondary,
                borderRadius: 100,
                padding: EdgeInsets.symmetric(vertical: 10),
                borderColor: colorScheme(context).secondary,
                child: Center(
                    child: Text(
                  'Save',
                  style: textTheme(context).bodySmall?.copyWith(
                      color: colorScheme(context).surface,
                      fontSize: m.width * 0.025),
                )),
              ),
              SizedBox(
                height: 30,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
