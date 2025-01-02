import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/features/seller/seller_order/widget/all_orders_tab.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ResponsibleAllOrderPage extends StatefulWidget {
  const ResponsibleAllOrderPage({super.key});

  @override
  State<ResponsibleAllOrderPage> createState() =>
      _ResponsibleAllOrderPageState();
}

class _ResponsibleAllOrderPageState extends State<ResponsibleAllOrderPage> {
  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomAppBar(
        title: AppLocalizations.of(context)!.order_list,
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(13.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            Expanded(
              child: AllOrdersTab(isUser: true),
            ),
          ],
        ),
      ),
    );
  }
}
