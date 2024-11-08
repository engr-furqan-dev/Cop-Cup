import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';

import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';

import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final eventname = TextEditingController();
  final eventCatagory = TextEditingController();
  final eventaddress = TextEditingController();
  final eventOpeningDays = TextEditingController();
  final eventDescription = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(90),
        child: AppBar(
          forceMaterialTransparency: true,
          automaticallyImplyLeading: false,
          leading: IconButton(
              onPressed: () {},
              icon: IconButton(
                  onPressed: () {
                    context.pop();
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: colorScheme(context).onSurface,
                  ))),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
            Center(
              child: Text(
                'Upload Photos',
                style: textTheme(context).titleMedium?.copyWith(
                    fontSize: 16, color: colorScheme(context).onSurface),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            CustomTextFormField(
              hint: 'Event Name',
              autoValidateMode: AutovalidateMode.onUserInteraction,
              borderRadius: 12,
              hintColor: colorScheme(context).onSurface.withOpacity(0.8),
              controller: eventname,
              filled: true,
              fillColor: colorScheme(context).surface,
              borderColor: colorScheme(context).onSurface.withOpacity(.10),
              height: 70,
              focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              isDense: true,
            ),
            SizedBox(
              height: 20,
            ),
            CustomTextFormField(
              hint: 'Catagory',
              autoValidateMode: AutovalidateMode.onUserInteraction,
              borderRadius: 12,
              hintColor: colorScheme(context).onSurface.withOpacity(0.8),
              controller: eventCatagory,
              filled: true,
              fillColor: colorScheme(context).surface,
              borderColor: colorScheme(context).onSurface.withOpacity(.10),
              height: 70,
              focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              isDense: true,
            ),
            SizedBox(
              height: 20,
            ),
            CustomTextFormField(
              hint: 'Address',
              autoValidateMode: AutovalidateMode.onUserInteraction,
              borderRadius: 12,
              hintColor: colorScheme(context).onSurface.withOpacity(0.8),
              controller: eventaddress,
              filled: true,
              fillColor: colorScheme(context).surface,
              borderColor: colorScheme(context).onSurface.withOpacity(.10),
              height: 70,
              focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              isDense: true,
              maxline: 4,
            ),
            SizedBox(
              height: 20,
            ),
            CustomTextFormField(
              hint: 'Opening Days',
              autoValidateMode: AutovalidateMode.onUserInteraction,
              borderRadius: 12,
              hintColor: colorScheme(context).onSurface.withOpacity(0.8),
              controller: eventOpeningDays,
              filled: true,
              fillColor: colorScheme(context).surface,
              borderColor: colorScheme(context).onSurface.withOpacity(.10),
              height: 70,
              focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              isDense: true,
            ),
            SizedBox(
              height: 20,
            ),
            CustomTextFormField(
              hint: 'Description',
              autoValidateMode: AutovalidateMode.onUserInteraction,
              borderRadius: 12,
              hintColor: colorScheme(context).onSurface.withOpacity(0.8),
              controller: eventDescription,
              filled: true,
              fillColor: colorScheme(context).surface,
              borderColor: colorScheme(context).onSurface.withOpacity(.10),
              height: 70,
              focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              isDense: true,
              maxline: 6,
            ),
            SizedBox(
              height: 90,
            ),
            CustomButton(
              iconColor: colorScheme(context).secondary,
              arrowCircleColor: colorScheme(context).surface,
              text: 'Create Event',
              backgroundColor: colorScheme(context).secondary,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
