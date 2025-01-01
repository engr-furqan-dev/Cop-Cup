import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/features/seller/coupons/controller/coupon_controller.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SellerCoupanPage extends StatefulWidget {
  const SellerCoupanPage({super.key});

  @override
  State<SellerCoupanPage> createState() => _SellerCoupanPageState();
}

class _SellerCoupanPageState extends State<SellerCoupanPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<CouponController>(context, listen: false);
      provider.getAllCouponsOfSeller(context: context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        onLeadingPressed: () => context.pop(),
        title: AppLocalizations.of(context)!.all_coupons,
        action: IconButton(
          onPressed: () {
            context.pushNamed(AppRoute.createCoupon);
          },
          icon: Icon(Icons.add_circle_outline),
        ),
      ),
      body: Consumer<CouponController>(
        builder: (context, provider, child) {
          if (provider.isCouponLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          final data = provider.couponsList;

          if (data.isEmpty) {
            return Center(
              child: Text(AppLocalizations.of(context)!.no_coupon_found),
            );
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final coupon = data[index];
              return Container(
                decoration: BoxDecoration(color: Colors.white, boxShadow: [
                  BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 2,
                      spreadRadius: 1),
                ]),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.grey.shade500,
                    child: Text(coupon.id.toString()),
                  ),
                  title: Text(
                    coupon.code,
                    style: textTheme(context)
                        .titleSmall!
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            "Valid from:",
                            style: textTheme(context)
                                .labelMedium!
                                .copyWith(fontWeight: FontWeight.w600),
                          ),
                          SizedBox(width: 5),
                          Text(
                            DateFormat("yyyy-MM-dd").format(coupon.validFrom),
                            style: textTheme(context)
                                .labelMedium!
                                .copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            "Valid until:",
                            style: textTheme(context)
                                .labelMedium!
                                .copyWith(fontWeight: FontWeight.w600),
                          ),
                          SizedBox(width: 5),
                          Text(
                            DateFormat("yyyy-MM-dd").format(coupon.validUntil),
                            style: textTheme(context)
                                .labelMedium!
                                .copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      )
                    ],
                  ),
                  trailing: Column(
                    children: [
                      Text(
                        "\$${coupon.discountAmount.toStringAsFixed(1)}",
                        style: textTheme(context).titleMedium,
                      ),
                      Text(
                        "${coupon.discountPercentage.toStringAsFixed(0)}%",
                        style: textTheme(context).labelMedium,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
