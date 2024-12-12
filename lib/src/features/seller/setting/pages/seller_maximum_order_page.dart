import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_event/controller/event_controller.dart';
import 'package:flutter_application_copcup/src/features/seller/seller_order/provider/seller_order_provider.dart';
import 'package:flutter_application_copcup/src/models/event_model.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SellerMaximumOrderPage extends StatefulWidget {
  const SellerMaximumOrderPage({super.key});

  @override
  State<SellerMaximumOrderPage> createState() => _SellerMaximumOrderPageState();
}

class _SellerMaximumOrderPageState extends State<SellerMaximumOrderPage> {
  TextEditingController orderLimitController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  int? selectedEventId;
  String? selectedEvent;
  List<EventModel> events = [];
  getEvents() async {
    final provider = Provider.of<EventController>(context, listen: false);
    await provider.getEventList();
    setState(() {
      events = provider.eventList;
      print(provider.eventList);
    });
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getEvents();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Maximum Order Limit',
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.0),
                  child: Text('Set up your maximum orders limit..',
                      style: textTheme(context).labelLarge?.copyWith(
                          color: AppColor.appGreyColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          letterSpacing: 0)),
                ),
              ),
              SizedBox(
                height: 60,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.0),
                  child: Text(
                    'Orders Limit',
                    style: textTheme(context).titleSmall?.copyWith(
                        color: colorScheme(context).onSurface,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              CustomTextFormField(
                validator: (val) {
                  if (val!.isEmpty) {
                    return 'please enter limit';
                  }
                  return null;
                },
                borderRadius: 12,
                hint: '200',
                keyboardType: TextInputType.number,
                hintColor: AppColor.appGreyColor.withOpacity(.7),
                controller: orderLimitController,
                contentPadding:
                    EdgeInsets.symmetric(vertical: 18, horizontal: 10),
                borderColor: AppColor.appGreyColor.withOpacity(.15),
                focusBorderColor: AppColor.appGreyColor.withOpacity(.15),
                fillColor: colorScheme(context).surface,
                filled: true,
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: double.infinity,
                height: size.height * 0.07,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: colorScheme(context).onSurface.withOpacity(.10),
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButton(
                    underline: SizedBox.shrink(),
                    value: selectedEvent,
                    hint: Text('Select Event'),
                    isExpanded: true,
                    icon: Icon(Icons.arrow_drop_down),
                    items: events.map((event) {
                      return DropdownMenuItem(
                        value: event.eventName,
                        child: Text(
                          event.eventName,
                          style: textTheme(context).bodyLarge?.copyWith(
                              color: colorScheme(context)
                                  .onSurface
                                  .withOpacity(0.7),
                              fontWeight: FontWeight.w500),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedEvent = value;
                        selectedEventId = events
                            .firstWhere((event) => event.eventName == value)
                            .id;
                        print('$selectedEventId');
                      });
                    },
                  ),
                ),
              ),
              SizedBox(
                height: 70,
              ),
              Consumer<SellerOrderProvider>(
                builder: (context, provider, child) => CustomButton(
                  text: 'Save',
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final String limit = orderLimitController.text.trim();
                      final eventid = selectedEventId;
                      provider.orderLimit(
                        context: context,
                        orderLimit: int.parse(limit),
                        eventId: eventid!,
                      );
                    }
                  },
                  boxShadow: [
                    BoxShadow(
                        color: colorScheme(context).onSurface.withOpacity(.3),
                        offset: Offset(1, 2),
                        blurRadius: 8)
                  ],
                  backgroundColor: colorScheme(context).secondary,
                  arrowCircleColor: colorScheme(context).surface,
                  iconColor: colorScheme(context).secondary,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
