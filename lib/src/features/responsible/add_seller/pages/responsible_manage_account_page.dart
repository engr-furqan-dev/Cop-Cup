import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/app_bar/app_bar.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_seller/seller_auth_controller/seller_auth_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_auth/responsible_auth_controller/responsible_auth_controller.dart';

import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../common/constants/static_data.dart';

class ResponsibleManageAccountPage extends StatefulWidget {
  const ResponsibleManageAccountPage({super.key});

  @override
  State<ResponsibleManageAccountPage> createState() =>
      _ResponsibleManageAccountPageState();
}

class _ResponsibleManageAccountPageState
    extends State<ResponsibleManageAccountPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getSeller();
      getResponsible();
    });

    super.initState();
  }

  getSeller() async {
    final provider = Provider.of<SellerAuthController>(context, listen: false);
    await provider.getSellerList();
    print(provider.allSellerList);
  }

  getResponsible() async {
    final provider =
        Provider.of<ResponsibleAuthController>(context, listen: false);
    await provider.getProfessionalData();
    print(provider.professional);
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SellerAuthController>(context);

    return Scaffold(
      appBar: ResponsibleAppBar(
        title: AppLocalizations.of(context)!.na_manageAccount,
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await getSeller();
          await getResponsible();
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.na_sellerAccounts,
                style: textTheme(context).titleSmall?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 10),
              Consumer<SellerAuthController>(
                builder: (context, provider, child) {
                  if (provider.isSelerLoading) {
                    return CircularProgressIndicator();
                  } else {
                    return Container(
                        height: 160,
                        child: ListView.builder(
                          itemCount: provider.allSellerList.length,
                          itemBuilder: (context, index) {
                            print(provider.allSellerList);

                            final seller = provider.allSellerList[index];
                            return AccountCard(
                              id: seller.id.toString(),
                              name: seller.name,
                              role: AppLocalizations.of(context)!.role_seller,
                              selected: false,
                            );
                          },
                        ));
                  }
                },
              ),
              SizedBox(height: 30),
              Text(
                AppLocalizations.of(context)!.na_responsibleAccounts,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Consumer<ResponsibleAuthController>(
                builder: (context, provider, child) {
                  log(provider.professional.toString());
                  log('${StaticData.userId}');

                  final professional = provider.professional;
                  log(professional.toString());
                  log(professional?.image.toString() ?? '');
                  if (professional == null) {
                    return Center(child: CircularProgressIndicator());
                  }
                  return ProfessionalCard(
                    name: professional.name,
                    role: AppLocalizations.of(context)!.roleResponsible,
                    selected: false,
                  );
                },
              ),
              Spacer(),
              CustomButton(
                text: AppLocalizations.of(context)!.na_addSellerAccount,
                onPressed: () {
                  context.pushNamed(AppRoute.addSellerAccount);
                },
                backgroundColor: colorScheme(context).secondary,
                iconColor: colorScheme(context).secondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AccountCard extends StatelessWidget {
  final String id;
  final String name;
  final String role;
  final bool selected;

  AccountCard({
    required this.id,
    required this.name,
    required this.role,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SellerAuthController>(context);
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      padding: EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border:
            Border.all(color: colorScheme(context).onSurface.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
              radius: 19,
              backgroundColor: colorScheme(context).secondary,
              child: SvgPicture.asset(
                AppIcons.profileInActiveIcon,
                height: 17,
              )),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: textTheme(context).bodyLarge?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w600),
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  role,
                  style: textTheme(context).labelMedium?.copyWith(
                      color: colorScheme(context).onSurface.withOpacity(0.3),
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              radius: 15,
              backgroundColor: Colors.green,
              child: IconButton(
                onPressed: () {
                  context.pushNamed(AppRoute.editSellerPage);
                },
                icon: Icon(
                  Icons.edit,
                  color: colorScheme(context).surface,
                  size: 15,
                ),
              ),
            ),
          ),
          CircleAvatar(
            radius: 15,
            backgroundColor: Colors.red,
            child: IconButton(
              onPressed: () {
                provider.deleteSeller(context: context, id: id);
              },
              icon: Icon(
                Icons.delete,
                color: colorScheme(context).surface,
                size: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfessionalCard extends StatelessWidget {
  final String name;
  final String role;
  final bool selected;

  ProfessionalCard(
      {required this.name, required this.role, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      padding: EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border:
            Border.all(color: colorScheme(context).onSurface.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
              radius: 19,
              backgroundColor: colorScheme(context).secondary,
              child: SvgPicture.asset(
                AppIcons.profileInActiveIcon,
                height: 17,
              )),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: textTheme(context).bodyLarge?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w600),
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  role,
                  style: textTheme(context).labelMedium?.copyWith(
                      color: colorScheme(context).onSurface.withOpacity(0.3),
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              radius: 15,
              backgroundColor: Colors.green,
              child: IconButton(
                onPressed: () {
                  context.pushNamed(AppRoute.editResponsibleProfile);
                },
                icon: Icon(
                  Icons.edit,
                  color: colorScheme(context).surface,
                  size: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
