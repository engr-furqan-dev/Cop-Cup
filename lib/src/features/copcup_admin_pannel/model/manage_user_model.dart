import 'package:flutter_application_copcup/src/common/constants/app_images.dart';

List<ManageuserModel> manageuserList = [
  ManageuserModel(
      name: 'Matthew Wilson',
      image: AppImages.userImage,
      level: 'Super Admin',
      accountCreated: '06 -03-2021',
      roleCreated: '06 -03-2021'),
  ManageuserModel(
      name: 'Sarah Martinez',
      image: AppImages.userImage,
      level: 'Super Admin',
      accountCreated: '06 -03-2021',
      roleCreated: '06 -03-2021'),
  ManageuserModel(
      name: 'Christopher Brown',
      image: AppImages.userImage,
      level: 'Admin',
      accountCreated: '18 -03-2021',
      roleCreated: '20 -03-2021'),
  ManageuserModel(
      name: 'Emily Thompson',
      image: AppImages.userImage,
      level: 'Manager',
      accountCreated: '11 -06-2021',
      roleCreated: '11 -06-2021'),
  ManageuserModel(
      name: 'David Smith',
      image: AppImages.userImage,
      level: 'Manager',
      accountCreated: '25 -06-2021',
      roleCreated: '28 -06-2021'),
  ManageuserModel(
      name: 'Sarah Martinez',
      image: AppImages.userImage,
      level: 'Super Admin',
      accountCreated: '06 -03-2021',
      roleCreated: '06 -03-2021'),
  ManageuserModel(
      name: 'Christopher Brown',
      image: AppImages.userImage,
      level: 'Admin',
      accountCreated: '18 -03-2021',
      roleCreated: '20 -03-2021'),
  ManageuserModel(
      name: 'Emily Thompson',
      image: AppImages.userImage,
      level: 'Manager',
      accountCreated: '11 -06-2021',
      roleCreated: '11 -06-2021'),
  ManageuserModel(
      name: 'David Smith',
      image: AppImages.userImage,
      level: 'Manager',
      accountCreated: '25 -06-2021',
      roleCreated: '28 -06-2021'),
];

class ManageuserModel {
  final String name;
  final String image;
  final String level;
  final String accountCreated;
  final String roleCreated;

  ManageuserModel({
    required this.name,
    required this.image,
    required this.level,
    required this.accountCreated,
    required this.roleCreated,
  });
}
