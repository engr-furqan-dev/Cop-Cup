import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/responsible/app_bar/app_bar.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../common/utils/validations.dart';

class ManageEventsPage extends StatefulWidget {
  const ManageEventsPage({super.key});

  @override
  State<ManageEventsPage> createState() => _ManageEventsPageState();
}

class _ManageEventsPageState extends State<ManageEventsPage> {
  final ImagePicker _picker = ImagePicker();
  final ValueNotifier<File?> _profileImageNotifier = ValueNotifier<File?>(null);

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      _profileImageNotifier.value = File(pickedFile.path);
    }
  }

  final eventTitle = TextEditingController();
  final eventType = TextEditingController();
  final eventLocation = TextEditingController();
  final eventDays = TextEditingController();
  final eventDescriptiion = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ResponsibleAppBar(
        title: "Manage Events",
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR66M-AwWxkMvAvTtVEqKZt0pDXCyN8hbZWrQ&s',
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: GestureDetector(
                      onTap: () {
                        _pickImage();
                      },
                      child: Container(
                        padding: EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: colorScheme(context).primary, width: 4),
                          borderRadius: BorderRadius.circular(12),
                          color: colorScheme(context).surface,
                        ),
                        child: Icon(Icons.photo_outlined,
                            color: colorScheme(context).primary, size: 20),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              CustomTextFormField(
                hint: 'Gourmet Bites',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) =>
                    Validation.fieldValidation(value, 'Event Name'),
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: eventTitle,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 70,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                isDense: true,
              ),
              SizedBox(
                height: 25,
              ),
              CustomTextFormField(
                hint: 'Music',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) =>
                    Validation.fieldValidation(value, 'Event Type'),
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: eventType,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 70,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                isDense: true,
              ),
              SizedBox(
                height: 25,
              ),
              CustomTextFormField(
                hint: '7 El Batrawy Street, Qalyub',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) =>
                    Validation.fieldValidation(value, 'Event Location'),
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: eventLocation,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 70,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                isDense: true,
              ),
              SizedBox(
                height: 25,
              ),
              CustomTextFormField(
                validator: (value) =>
                    Validation.fieldValidation(value, 'Event Days'),
                hint: 'Mon-Thu',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: eventDays,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 70,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                isDense: true,
              ),
              SizedBox(
                height: 25,
              ),
              CustomTextFormField(
                hint:
                    'Join us for an unforgettable evening of music, magic, and memories at ....',
                validator: (value) =>
                    Validation.fieldValidation(value, 'Event Description'),
                autoValidateMode: AutovalidateMode.onUserInteraction,
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: eventDescriptiion,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 70,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                isDense: true,
                maxline: 6,
              ),
              SizedBox(
                height: 50,
              ),
              CustomButton(
                iconColor: colorScheme(context).secondary,
                arrowCircleColor: colorScheme(context).surface,
                text: 'Save Changes',
                backgroundColor: colorScheme(context).secondary,
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    context.pushNamed(AppRoute.responsibleBottomBar);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
