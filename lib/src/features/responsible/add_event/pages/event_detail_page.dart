import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/models/event_model.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EventDetailsPage extends StatelessWidget {
  final EventModel eventModel;

  const EventDetailsPage({super.key, required this.eventModel});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: CustomAppBar(
        title: AppLocalizations.of(context)!.event_details,
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: NetworkImage("${eventModel.image}"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              eventModel.eventName,
              style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                SvgPicture.asset(
                  AppIcons.calenderIcon,
                  height: 15,
                  width: 15,
                  color: colorScheme(context).onSurface,
                ),
                SizedBox(width: 5),
                Text(
                  eventModel.days.toString(),
                  style: textTheme(context).titleSmall?.copyWith(
                        fontSize: 14,
                        color: colorScheme(context).onSurface.withOpacity(0.3),
                        fontWeight: FontWeight.w400,
                      ),
                ),
              ],
            ),
            Row(
              children: [
                Icon(Icons.location_on, size: 16),
                SizedBox(width: 5),
                Text(
                  eventModel.address,
                  style: textTheme(context).titleMedium?.copyWith(
                        color: colorScheme(context).onSurface.withOpacity(0.5),
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
            SizedBox(height: 5),
            Text(
              AppLocalizations.of(context)!.description,
              style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            SizedBox(height: 3),
            Text(
              eventModel.description,
              style: textTheme(context).titleSmall?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(0.5),
                    fontWeight: FontWeight.w400,
                  ),
            ),
            SizedBox(height: 10),
            SizedBox(height: 30),
            CustomButton(
                iconColor: colorScheme(context).primary,
                arrowCircleColor: colorScheme(context).surface,
                text: AppLocalizations.of(context)!.edit_event,
                backgroundColor: colorScheme(context).primary,
                onPressed: () async {
                  context.pushNamed(AppRoute.responsibleManageEventsPage,
                      extra: eventModel);
                }),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
