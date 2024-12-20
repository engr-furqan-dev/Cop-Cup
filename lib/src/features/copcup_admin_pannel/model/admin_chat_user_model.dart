import 'package:flutter_application_copcup/src/common/constants/app_images.dart';

class AdminChatUserModel {
  final String image;
  final String name;
  final String recentMsg;
  final String time;
  AdminChatUserModel({
    required this.image,
    required this.name,
    required this.recentMsg,
    required this.time,
  });
}

List<AdminChatUserModel> userChatlist = [
  AdminChatUserModel(
      image: AppImages.sellerUser,
      name: 'saim',
      time: '3 days',
      recentMsg: 'it is long ipsum avalaible'),
  AdminChatUserModel(
      image: AppImages.workShopsEvents,
      name: 'Annette Black',
      time: '4 days',
      recentMsg: 'it is long ipsum avalaible'),
  AdminChatUserModel(
      image: AppImages.asianFood,
      name: 'Annette Black',
      time: '',
      recentMsg: 'it is long ipsum avalaible'),
  AdminChatUserModel(
      image: AppImages.personPic,
      name: 'Annette Black',
      time: '5 days',
      recentMsg: 'it is long ipsum avalaible'),
  AdminChatUserModel(
      image: AppImages.alcholImage,
      name: 'Annette Black',
      time: '3 days',
      recentMsg: 'it is long ipsum avalaible'),
  AdminChatUserModel(
      image: AppImages.appLogoImageLargen,
      name: 'Annette Black',
      time: '13 days',
      recentMsg: 'it is long ipsum avalaible'),
  AdminChatUserModel(
      image: AppImages.appLogo,
      name: 'Annette Black',
      time: '3 days',
      recentMsg: 'it is long ipsum avalaible'),
  AdminChatUserModel(
      image: AppImages.burgerImage,
      name: 'Annette Black',
      time: '3 days',
      recentMsg: 'it is long ipsum avalaible'),
  AdminChatUserModel(
      image: AppImages.userImage,
      name: 'Annette Black',
      time: '3 days',
      recentMsg: 'it is long ipsum avalaible'),
];
