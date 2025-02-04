import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_event/widgets/all_events_tab.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_event/widgets/enrolled_events_tab.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AllEventPage extends StatefulWidget {
  const AllEventPage({super.key});

  @override
  State<AllEventPage> createState() => _AllEventPageState();
}

class _AllEventPageState extends State<AllEventPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, // Number of tabs
      child: Scaffold(
        appBar: CustomAppBar(
          title: AppLocalizations.of(context)!.manage_events,
          onLeadingPressed: () {
            context.pop();
          },
        ),
        body: Column(
          children: [
            TabBar(
              tabs: [
                Tab(text: AppLocalizations.of(context)!.all_events),
                Tab(text: "Enrolled"),
              ],
            ),
            Expanded(
              child: const TabBarView(
                children: [
                  AllEventsTab(),
                  EnrolledEventsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
