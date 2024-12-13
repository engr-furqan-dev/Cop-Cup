import 'package:flutter_application_copcup/src/common/constants/app_images.dart';

class AdimPromoCodeModel {
  final String image;
  final String couponNumber;
  final String endTime;
  final String usageCount;

  AdimPromoCodeModel({
    required this.image,
    required this.couponNumber,
    required this.endTime,
    required this.usageCount,
  });
}

List<AdimPromoCodeModel> adminCouponList = [
  AdimPromoCodeModel(
    image: AppImages.adminGiftIcon,
    couponNumber: 'FESTIVE20',
    endTime: 'Applicable on all items',
    usageCount: '50',
  ),
  AdimPromoCodeModel(
    image: AppImages.adminStarIcon,
    couponNumber: 'SUMMER25',
    endTime: 'Valid until 31st August',
    usageCount: '30',
  ),
  AdimPromoCodeModel(
    image: AppImages.adminGiftIcon,
    couponNumber: 'FESTIVE20',
    endTime: 'Applicable on all items',
    usageCount: '50',
  ),
  AdimPromoCodeModel(
    image: AppImages.adminStarIcon,
    couponNumber: 'SUMMER25',
    endTime: 'Valid until 31st August',
    usageCount: '30',
  ),
];
