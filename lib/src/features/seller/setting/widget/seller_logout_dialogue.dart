import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/user/auth/controller/auth_controller.dart';
import 'package:provider/provider.dart';

class SellerLogOutDialogue extends StatelessWidget {
  const SellerLogOutDialogue({super.key});
  // Future<void> logoutSeller(BuildContext context) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   await prefs.clear();
  //   context.pushNamed(AppRoute.sigInMethodSelectionPage);
  // }

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return CustomContainer(
      height: m.height * 0.2,
      width: m.width,
      borderRadius: 0,
      child: Column(
        children: [
          SizedBox(
            height: 20,
          ),
          Text(
            'Are you sure to logout?',
            style: textTheme(context)
                .bodyMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          SizedBox(
            height: 30,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CustomContainer(
                onTap: () {
                  Navigator.pop(context);
                },
                height: 45,
                width: 170,
                color: colorScheme(context).surface,
                borderRadius: 100,
                borderColor: colorScheme(context).secondary,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(),
                      Text(
                        'Cancel',
                        style: textTheme(context)
                            .titleSmall
                            ?.copyWith(color: colorScheme(context).secondary),
                      ),
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: colorScheme(context).secondary,
                        child: Center(
                          child: Icon(
                            Icons.arrow_forward,
                            color: colorScheme(context).surface,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Consumer<AuthController>(
                  builder: (context, provider, child) => CustomContainer(
                        onTap: () {
                          provider.logout(context);
                          // logoutSeller(context);
                          // Navigator.pop(context);
                        },
                        height: 45,
                        width: 170,
                        color: colorScheme(context).secondary,
                        borderRadius: 100,
                        borderColor: colorScheme(context).secondary,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(),
                              Text(
                                'Yes Logout',
                                style: textTheme(context).titleSmall?.copyWith(
                                    color: colorScheme(context).surface),
                              ),
                              CircleAvatar(
                                radius: 16,
                                backgroundColor: colorScheme(context).surface,
                                child: Center(
                                  child: Icon(
                                    Icons.arrow_forward,
                                    color: colorScheme(context).secondary,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      )),
            ],
          )
        ],
      ),
    );
  }
}
