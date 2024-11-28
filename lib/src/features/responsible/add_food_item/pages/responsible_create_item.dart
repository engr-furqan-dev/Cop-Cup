import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_copcup/src/common/utils/validations.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_item/controller/food_item_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_item/repository/food_item_repository.dart';
import 'package:flutter_application_copcup/src/models/food_item_model.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

import '../../../../common/constants/app_images.dart';
import '../../../../common/constants/global_variable.dart';
import '../../../../common/utils/image_picker_dialog.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_buton.dart';
import '../../../../routes/go_router.dart';

class ResponsibleCreateItemPage extends StatefulWidget {
  const ResponsibleCreateItemPage({super.key});

  @override
  State<ResponsibleCreateItemPage> createState() =>
      _ResponsibleCreateItemPageState();
}

class _ResponsibleCreateItemPageState extends State<ResponsibleCreateItemPage> {
  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;
  final TextEditingController itemType = TextEditingController();
  final itemName = TextEditingController();
  final itemPrice = TextEditingController();
  final itemCatagory = TextEditingController();

  final itemDescription = TextEditingController();
  final TextEditingController itemTiming = TextEditingController();
  final List<String> alcoholTypes = [
    'Beer',
    'Wine',
    'Whiskey',
    'Non-Alcoholic'
  ];
  final _formKey = GlobalKey<FormState>();

  final FoodItemController controller = FoodItemController(
      FoodItemRepository(ApiEndpoints.createFoodCatagory)); // Replace URL

  Future<void> _showImagePickerDialog() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Image Source'),
        actions: [
          TextButton(
            onPressed: () async {
              final pickedFile =
                  await _picker.pickImage(source: ImageSource.camera);
              if (pickedFile != null) {
                setState(() {
                  _selectedImage = pickedFile;
                });
              }
              Navigator.pop(context);
            },
            child: const Text('Camera'),
          ),
          TextButton(
            onPressed: () async {
              final pickedFile =
                  await _picker.pickImage(source: ImageSource.gallery);
              if (pickedFile != null) {
                setState(() {
                  _selectedImage = pickedFile;
                });
              }
              Navigator.pop(context);
            },
            child: const Text('Gallery'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickTime(BuildContext context) async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      final now = DateTime.now();
      final formattedTime = DateFormat.jm().format(
        DateTime(
          now.year,
          now.month,
          now.day,
          pickedTime.hour,
          pickedTime.minute,
        ),
      );
      itemTiming.text = formattedTime;
    }
  }

  Future<void> _submitItem() async {
    if (_formKey.currentState!.validate() && _selectedImage != null) {
      // Create FoodItem instance
      final newItem = FoodItem(
        name: itemName.text,
        image: _selectedImage!.path,
        foodCategoryId: int.parse(itemCatagory.text),
        eventId: 101, // Replace with actual event ID if required
        price: double.parse(itemPrice.text),
        isAlcoholic: itemType.text != 'Non-Alcoholic',
        description: itemDescription.text,
        startTime: DateTime.now(),
        endTime: DateTime.now().add(const Duration(hours: 2)),
      );

      // Send data using the controller
      final success = await controller.addItem(newItem);

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Item created successfully'),
          backgroundColor: Colors.green,
        ));
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Failed to create item'),
          backgroundColor: Colors.red,
        ));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Please fill all fields and upload an image.'),
        backgroundColor: Colors.orange,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Create Item',
        onLeadingPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              GestureDetector(
                onTap: _showImagePickerDialog,
                child: Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: colorScheme(context).surface,
                    boxShadow: [
                      BoxShadow(
                        color: colorScheme(context).outline.withOpacity(0.3),
                        offset: const Offset(3, 3),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: _selectedImage == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(
                                child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: SvgPicture.asset(
                                AppIcons.uploadIcon,
                                fit: BoxFit.fill,
                              ),
                            )),
                            const SizedBox(
                              height: 20,
                            ),
                            Text(
                              'Upload Icon',
                              style: textTheme(context).titleMedium?.copyWith(
                                  fontSize: 16,
                                  color: colorScheme(context).onSurface),
                            )
                          ],
                        )
                      : Image.file(
                          File(_selectedImage!.path),
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              SizedBox(
                height: 15,
              ),
              CustomTextFormField(
                autoValidateMode: AutovalidateMode.onUserInteraction,
                hint: 'Item Name',
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: itemName,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 60,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 16, horizontal: 10),
                isDense: true,
                validator: (value) =>
                    Validation.fieldValidation(value, 'Item Name'),
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: CustomTextFormField(
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  hint: 'Item Price',
                  borderRadius: 12,
                  hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                  controller: itemPrice,
                  filled: true,
                  fillColor: colorScheme(context).surface,
                  borderColor: colorScheme(context).onSurface.withOpacity(.10),
                  height: 60,
                  focusBorderColor:
                      colorScheme(context).onSurface.withOpacity(.10),
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 16, horizontal: 10),
                  isDense: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  validator: (value) =>
                      Validation.fieldValidation(value, 'Item Price'),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              CustomTextFormField(
                autoValidateMode: AutovalidateMode.onUserInteraction,
                hint: 'Category',
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: itemCatagory,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 60,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 16, horizontal: 10),
                isDense: true,
                validator: (value) =>
                    Validation.fieldValidation(value, 'Category'),
              ),
              SizedBox(
                height: 19,
              ),
              CustomTextFormField(
                autoValidateMode: AutovalidateMode.onUserInteraction,
                hint: 'Type of Alcohol or not?',
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: itemType,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 60,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 16, horizontal: 10),
                isDense: true,
                validator: (value) => Validation.fieldValidation(
                    value, 'Type of Alcohol or not?'),
                suffixIcon: PopupMenuButton<String>(
                  icon: Icon(
                    Icons.arrow_drop_down,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(0.4),
                  ),
                  onSelected: (String value) {
                    setState(() {
                      itemType.text = value;
                    });
                  },
                  itemBuilder: (BuildContext context) {
                    return alcoholTypes
                        .map<PopupMenuItem<String>>((String value) {
                      return PopupMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList();
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 15),
                child: CustomTextFormField(
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  hint: 'Item Description',
                  borderRadius: 12,
                  hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                  controller: itemDescription,
                  filled: true,
                  fillColor: colorScheme(context).surface,
                  borderColor: colorScheme(context).onSurface.withOpacity(.10),
                  height: 60,
                  focusBorderColor:
                      colorScheme(context).onSurface.withOpacity(.10),
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 16, horizontal: 10),
                  isDense: true,
                  validator: (value) =>
                      Validation.fieldValidation(value, 'Item Description'),
                  maxline: 5,
                ),
              ),
              CustomTextFormField(
                autoValidateMode: AutovalidateMode.onUserInteraction,
                hint: 'Timings',
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: itemTiming,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 60,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 16, horizontal: 10),
                isDense: true,
                readOnly: true,
                validator: (value) =>
                    Validation.fieldValidation(value, 'Timings'),
                suffixIcon: GestureDetector(
                  onTap: () async {
                    await _pickTime(context);
                  },
                  child: Icon(
                    Icons.access_time,
                    color: colorScheme(context).onSurface.withOpacity(0.6),
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              CustomButton(
                height: 55,
                iconColor: colorScheme(context).secondary,
                backgroundColor: colorScheme(context).secondary,
                text: 'Create Item',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text("Item created successfully "),
                      backgroundColor: colorScheme(context).secondary,
                    ));
                    showGeneralDialog(
                        context: context,
                        barrierDismissible: true,
                        barrierLabel: MaterialLocalizations.of(context)
                            .modalBarrierDismissLabel,
                        barrierColor: Colors.black45,
                        transitionDuration: const Duration(milliseconds: 200),
                        pageBuilder: (BuildContext buildContext,
                            Animation animation, Animation secondaryAnimation) {
                          return Center(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white,
                              ),
                              width: MediaQuery.of(context).size.width * 0.7,
                              height: MediaQuery.of(context).size.height * 0.5,
                              padding: EdgeInsets.all(20),
                              child: Column(children: [
                                Center(
                                  child: Lottie.asset(
                                    AppLottieImage.lottieCongrats,
                                    height: 142,
                                    width: 139,
                                  ),
                                ),
                                Center(
                                  child: Text('Congratulations',
                                      style: textTheme(context)
                                          .titleLarge
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontWeight: FontWeight.w600)),
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Center(
                                  child: Text(
                                      'You Have Successfully Create new item',
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontWeight: FontWeight.w400)),
                                ),
                                const SizedBox(height: 30),
                                SizedBox(
                                  width: size.width * 0.7,
                                  height: size.height * 0.07,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      // _submitItem();
                                      context.pushNamed(
                                          AppRoute.responsibleBottomBar);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          colorScheme(context).secondary,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(30.0),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                          width: 20,
                                        ),
                                        Text('View Item',
                                            style: textTheme(context)
                                                .bodySmall
                                                ?.copyWith(
                                                    color: colorScheme(context)
                                                        .surface,
                                                    fontWeight:
                                                        FontWeight.w600)),
                                        CircleAvatar(
                                          radius: 15,
                                          backgroundColor:
                                              colorScheme(context).surface,
                                          child: Icon(
                                            Icons.arrow_forward,
                                            color:
                                                colorScheme(context).secondary,
                                            size: 15.0,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ]),
                            ),
                          );
                        });
                  }
                },
              ),
              SizedBox(
                height: 15,
              )
            ],
          ),
        ),
      ),
    );
  }
}
