import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/features/seller/coupons/controller/coupon_controller.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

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
        title: "All Coupons",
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
              child: Text("No Coupan Found"),
            );
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final coupon = data[index];
              return ListTile(
                title: Text(coupon.code),
              );
            },
          );
        },
      ),
    );
  }
}
