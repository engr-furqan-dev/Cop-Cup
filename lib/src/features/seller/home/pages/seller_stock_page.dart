import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/get_started/pages/choose_language_page.dart';
import 'package:flutter_application_copcup/src/features/seller/home/model/stock_model.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class SellerStockPage extends StatefulWidget {
  SellerStockPage({super.key});

  @override
  State<SellerStockPage> createState() => _SellerStockPageState();
}

class _SellerStockPageState extends State<SellerStockPage> {
  TextEditingController searchController = TextEditingController();

  @override
  List<String> categoryListImage = [
    AppImages.convenienceImage,
    AppImages.alcoholImage,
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
      appBar: CustomAppBar(title: 'Stock'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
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
                  child: SvgPicture.asset(AppIcons.searchIcon),
                ),
                suffixIcon: SizedBox(
                  width: 55,
                  height: 40,
                  child: Center(
                    child: CustomContainer(
                      height: 39,
                      width: 39,
                      borderRadius: 10,
                      color: colorScheme(context).secondary,
                      child: Center(
                          child: SvgPicture.asset(
                        AppIcons.moreIcon,
                        height: 22,
                      )),
                    ),
                  ),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 20),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(4, (index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomContainer(
                      onTap: () {
                        if (index == 3) {
                          context.pushNamed(AppRoute.sellerCategoryPage);
                        }
                      },
                      height: 73,
                      width: 75,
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
                                height: 50,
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
              height: 10,
            ),
            Expanded(
                child: GridView.builder(
                    itemCount: stockList.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisExtent: 210,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10),
                    itemBuilder: (context, index) => Stack(
                          children: [
                            CustomContainer(
                              onTap: () {},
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
                              borderColor:
                                  AppColor.appGreyColor.withOpacity(.02),
                              borderRadius: 24,
                              child: Column(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(24)),
                                    child: Image.asset(
                                      stockList[index].image,
                                      height: 137,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  CustomContainer(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 5, horizontal: 8),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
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
                                                      color:
                                                          colorScheme(context)
                                                              .onSurface,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 14),
                                            ),
                                            Text(
                                              '\$${stockList[index].price}',
                                              style: textTheme(context)
                                                  .bodyMedium
                                                  ?.copyWith(
                                                    color: colorScheme(context)
                                                        .primary,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 8.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Container(
                                          height: 24,
                                          width: 24,
                                          child: Center(
                                              child: SvgPicture.asset(
                                            AppIcons.editIcon,
                                            height: 10,
                                          )),
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: AppColor.kellyGreen),
                                        ),
                                        SizedBox(
                                          width: 8,
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              stockList.removeAt(index);
                                            });
                                          },
                                          child: Container(
                                            height: 24,
                                            width: 24,
                                            child: Center(
                                                child: SvgPicture.asset(
                                              AppIcons.deleteIcon,
                                              height: 12,
                                            )),
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: AppColor.redColor),
                                          ),
                                        )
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
                                            color:
                                                colorScheme(context).secondary,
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
                        )))
          ],
        ),
      ),
    );
  }
}
