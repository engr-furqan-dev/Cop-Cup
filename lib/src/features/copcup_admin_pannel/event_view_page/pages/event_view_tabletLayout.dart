import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';

class EventViewTabletLayout extends StatelessWidget {
  const EventViewTabletLayout({super.key});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Events View',
                style: textTheme(context).bodyMedium?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: m.width * 0.018,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: 10,
              ),
              CustomContainer(
                height: m.height * 0.45,
                width: double.infinity,
                borderRadius: 15,
                image: DecorationImage(
                  image: NetworkImage(
                    'https://media.istockphoto.com/id/484157630/photo/concert-crowd.jpg?s=2048x2048&w=is&k=20&c=hhEXkm0ZjY9NkMW-dCFIkKEh7IbZ0-fZJSqhmfZRQ5c=',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Electro Wibes Night',
                    style: textTheme(context).bodyMedium?.copyWith(
                        color: colorScheme(context).onSurface,
                        fontSize: m.width * 0.018,
                        fontWeight: FontWeight.w600),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      '06 -03-2021     10:21 PM',
                      style: textTheme(context).bodyMedium?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontSize: m.width * 0.012,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                ],
              ),
              Text(
                '123 street aveneu',
                style: textTheme(context).bodyMedium?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: m.width * 0.012,
                    fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'Discription',
                style: textTheme(context).bodyMedium?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: m.width * 0.018,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.',
                style: textTheme(context).bodyMedium?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: m.width * 0.012,
                    fontWeight: FontWeight.w400),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'Establishment',
                style: textTheme(context).bodyMedium?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: m.width * 0.018,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                decoration: BoxDecoration(
                    color: AppColor.appGreyColor.withOpacity(.08),
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(12))),
                height: 50,
                width: m.width,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Establishment ',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: colorScheme(context).onSurface,
                            fontSize: m.width * 0.013,
                            fontWeight: FontWeight.w600),
                      ),
                      Icon(
                        Icons.arrow_drop_down,
                        size: 30,
                      )
                    ],
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  border:
                      Border.all(color: AppColor.appGreyColor.withOpacity(.08)),
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Column(
                    mainAxisSize:
                        MainAxisSize.min, // Allows height to adjust to content
                    children: [
                      DataTable(
                        columnSpacing: m.width * 0.01,
                        columns: [
                          _buildHeaderCell(
                              'Name', m.width * 0.16, context, false),
                          _buildHeaderCell(
                              'Establishment ', m.width * 0.12, context, false),
                          _buildHeaderCell(
                              'Date', m.width * 0.13, context, true),
                          _buildHeaderCell(
                              'Contact', m.width * 0.13, context, true),
                          _buildHeaderCell(
                              'Status', m.width * 0.11, context, true),
                        ],
                        rows: List.generate(
                          15,
                          (index) => DataRow(
                            cells: [
                              DataCell(Row(
                                children: [
                                  CircleAvatar(
                                      radius: 15, child: Icon(Icons.person)),
                                  SizedBox(width: 10),
                                  SizedBox(
                                    width: m.width * 0.12,
                                    child: Text(
                                      'Matthew Wilson',
                                      overflow: TextOverflow.ellipsis,
                                      style: textTheme(context)
                                          .labelMedium
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontSize: m.width * 0.012,
                                              fontWeight: FontWeight.w400),
                                    ),
                                  ),
                                ],
                              )),
                              DataCell(SizedBox(
                                width: m.width * 0.12,
                                child: Text(
                                  'XYZ Company',
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme(context)
                                      .labelMedium
                                      ?.copyWith(
                                          color: colorScheme(context).onSurface,
                                          fontSize: m.width * 0.012,
                                          fontWeight: FontWeight.w400),
                                ),
                              )),
                              DataCell(Center(
                                child: Text(
                                  '6 jan to 9 feb 2020',
                                  style: textTheme(context)
                                      .labelMedium
                                      ?.copyWith(
                                          color: colorScheme(context).onSurface,
                                          fontSize: m.width * 0.011,
                                          fontWeight: FontWeight.w400),
                                ),
                              )),
                              DataCell(Center(
                                child: Text(
                                  '04-444-33333',
                                  style: textTheme(context)
                                      .labelMedium
                                      ?.copyWith(
                                          color: colorScheme(context).onSurface,
                                          fontSize: m.width * 0.011,
                                          fontWeight: FontWeight.w400),
                                ),
                              )),
                              DataCell(Center(
                                child: Text(
                                  'Approved',
                                  style: textTheme(context)
                                      .labelMedium
                                      ?.copyWith(
                                          color: colorScheme(context).onSurface,
                                          fontSize: m.width * 0.012,
                                          fontWeight: FontWeight.w400),
                                ),
                              )),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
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

  DataColumn _buildHeaderCell(
    String title,
    double width,
    context,
    bool isCenter,
  ) {
    var m = MediaQuery.of(context).size;
    return DataColumn(
      label: SizedBox(
        width: width,
        child: isCenter
            ? Center(
                child: Text(
                  title,
                  style: textTheme(context).labelMedium?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w500,
                      fontSize: m.width * 0.0135),
                ),
              )
            : Text(
                title,
                style: textTheme(context).labelMedium?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontWeight: FontWeight.w500,
                    fontSize: m.width * 0.0135),
              ),
      ),
    );
  }
}
