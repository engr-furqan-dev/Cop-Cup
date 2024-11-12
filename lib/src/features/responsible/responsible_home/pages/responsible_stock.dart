// ignore_for_file: override_on_non_overriding_member

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';

import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/common/widgets/app_bar/app_bar.dart';
import 'package:flutter_application_copcup/src/features/seller/home/model/stock_model.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ResponsibleStock extends StatefulWidget {
  ResponsibleStock({super.key});

  @override
  State<ResponsibleStock> createState() => _SellerStockPageState();
}

class _SellerStockPageState extends State<ResponsibleStock> {
  TextEditingController searchController = TextEditingController();

  @override
  List<String> categoryListImage = [
    AppImages.alcholImage,
    AppImages.convenienceImage,
    AppImages.petSuppliesImage,
    AppImages.petSuppliesImage,
  ];

  List<String> categoryListName = [
    'Convenience',
    'Alcohol',
    'Pet Supplies',
    'More'
  ];

  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Scaffold(
      appBar: ResponsibleAppBar(
        title: 'Stock',
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomContainer(
              boxShadow: [
                BoxShadow(
                    color: colorScheme(context).onSurface.withOpacity(.10),
                    offset: Offset(0, 3),
                    blurRadius: 12)
              ],
              child: CustomTextFormField(
                controller: searchController,
                fillColor: colorScheme(context).surface,
                borderRadius: 15,
                hint: 'Search for..',
                hintColor: AppColor.appGreyColor.withOpacity(.5),
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Transform.scale(
                      scale: 0.8, child: SvgPicture.asset(AppIcons.searchIcon)),
                ),
                suffixIcon: SizedBox(
                  width: 40,
                  height: 30,
                  child: Center(
                    child: CustomContainer(
                      height: 35,
                      width: 35,
                      borderRadius: 10,
                      color: colorScheme(context).secondary,
                      child: Center(
                          child: SvgPicture.asset(
                        AppIcons.moreIcon,
                        height: 16,
                      )),
                    ),
                  ),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 15),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              'Manage Category',
              style: textTheme(context).labelLarge?.copyWith(
                  letterSpacing: 0.2,
                  fontSize: 16,
                  color: colorScheme(context).onSurface),
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(4, (index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomContainer(
                      onTap: () {
                        if (index == 3) {
                          context.pushNamed(AppRoute.responsibleCategoryPage);
                        }
                      },
                      height: 55,
                      width: 60,
                      borderRadius: 5,
                      color: AppColor.categoryColor,
                      child: Center(
                        child: index == 3
                            ? Icon(
                                Icons.more_horiz_outlined,
                                size: 35,
                              )
                            : Image.asset(
                                categoryListImage[index],
                                height: 45,
                              ),
                      ),
                    ),
                    Text(
                      categoryListName[index],
                      style: textTheme(context).labelLarge?.copyWith(
                          letterSpacing: 0.2,
                          fontSize: 12,
                          color: colorScheme(context).onSurface),
                    )
                  ],
                );
              }),
            ),
            SizedBox(
              height: 15,
            ),
            GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: stockList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 155,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 10),
                itemBuilder: (context, index) => Stack(
                      children: [
                        CustomContainer(
                          onTap: () {
                            showStockDialog(context);
                          },
                          height: 235,
                          color: colorScheme(context).surface,
                          boxShadow: [
                            BoxShadow(
                                color: colorScheme(context)
                                    .onSurface
                                    .withOpacity(.25),
                                offset: Offset(0, 1),
                                blurRadius: 2)
                          ],
                          width: 235,
                          borderColor: AppColor.appGreyColor.withOpacity(.02),
                          borderRadius: 24,
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(24)),
                                child: Image.asset(
                                  stockList[index].image,
                                  height: 100,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              CustomContainer(
                                padding: EdgeInsets.symmetric(
                                    vertical: 5, horizontal: 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          stockList[index].drills,
                                          style: textTheme(context)
                                              .bodyMedium
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 12),
                                        ),
                                        Text(
                                          '\$${stockList[index].price}',
                                          style: textTheme(context)
                                              .bodyMedium
                                              ?.copyWith(
                                                color: colorScheme(context)
                                                    .primary,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    GestureDetector(
                                      onTap: () {},
                                      child: Container(
                                        height: 20,
                                        width: 20,
                                        child: Center(
                                            child: SvgPicture.asset(
                                          AppIcons.editIcon,
                                          height: 10,
                                        )),
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: AppColor.kellyGreen),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 8,
                                    ),
                                    // GestureDetector(
                                    //   onTap: () {
                                    //     setState(() {
                                    //       stockList.removeAt(index);
                                    //     });
                                    //   },
                                    //   child: Container(
                                    //     height: 20,
                                    //     width: 20,
                                    //     child: Center(
                                    //         child: SvgPicture.asset(
                                    //       AppIcons.deleteIcon,
                                    //       height: 10,
                                    //     )),
                                    //     decoration: BoxDecoration(
                                    //         shape: BoxShape.circle,
                                    //         color: AppColor.redColor),
                                    //   ),
                                    // )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        index == 1
                            ? Container(
                                color: colorScheme(context)
                                    .surface
                                    .withOpacity(.6),
                                child: Align(
                                  alignment: Alignment.topRight,
                                  child: Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: CustomContainer(
                                        color: colorScheme(context).secondary,
                                        borderRadius: 30,
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 5, vertical: 1),
                                        child: Text(
                                          'Out Of Stock',
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                fontSize: 7,
                                                color: colorScheme(context)
                                                    .surface,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        )),
                                  ),
                                ),
                              )
                            : SizedBox()
                      ],
                    )),
            SizedBox(
              height: 40,
            ),
            CustomButton(
              height: 55,
              iconColor: colorScheme(context).secondary,
              backgroundColor: colorScheme(context).secondary,
              text: 'Add Item',
              onPressed: () {
                context.pushNamed(AppRoute.responsibleManageCategoryPage);
              },
            ),
            SizedBox(
              height: 25,
            )
          ],
        ),
      ),
    );
  }
}

void showStockDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      final size = MediaQuery.of(context).size;
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Container(
            height: 450,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.network(
                  'https://img.freepik.com/free-vector/isolated-delicious-hamburger-cartoon_1308-134213.jpg?semt=ais_hybrid',
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 20),
                Text(
                  'Drills',
                  style: textTheme(context)
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w600, fontSize: 24),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'You have successfully placed an order party with friends. Enjoy the event!',
                    textAlign: TextAlign.center,
                    style: textTheme(context).bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: size.width * 0.6,
                  height: size.height * 0.08,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("This Product is out of stock "),
                          backgroundColor: colorScheme(context).secondary,
                        ),
                      );
                      context.pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme(context).surface,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: colorScheme(context).secondary),
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(width: 20),
                        Text('Out Of Stock',
                            style: textTheme(context).bodySmall?.copyWith(
                                color: colorScheme(context).secondary,
                                fontWeight: FontWeight.w600)),
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: colorScheme(context).secondary,
                          child: Icon(
                            Icons.arrow_forward,
                            color: colorScheme(context).surface,
                            size: 15.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: size.width * 0.6,
                  height: size.height * 0.08,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content:
                            Text("Request for stock submitted succesfully"),
                        backgroundColor: colorScheme(context).secondary,
                      ));
                      context.pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme(context).secondary,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: colorScheme(context).secondary),
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(width: 20),
                        Text('Bring Back To Stock',
                            style: textTheme(context).bodySmall?.copyWith(
                                color: colorScheme(context).surface,
                                fontWeight: FontWeight.w600)),
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: colorScheme(context).surface,
                          child: Icon(
                            Icons.arrow_forward,
                            color: colorScheme(context).primary,
                            size: 15.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
