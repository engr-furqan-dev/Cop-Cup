// import 'package:flutter/material.dart';
// import 'package:flutter_application_copcup/src/features/get_started/provider/color_provider.dart';
// import 'package:provider/provider.dart';
// import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
// import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
// import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
// import 'package:flutter_application_copcup/src/features/get_started/widgets/custom_user_card.dart';
// import 'package:flutter_application_copcup/src/routes/go_router.dart';
// import 'package:go_router/go_router.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// class RoleSelectionPage extends StatelessWidget {
//   const RoleSelectionPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final roleProvider = Provider.of<RoleProvider>(context);

//     return SafeArea(
//       child: Scaffold(
//         body: Padding(
//           padding: const EdgeInsets.all(2),
//           child: Column(
//             children: [
//               const SizedBox(height: 20),
//               Center(
//                 child: Image.asset(
//                   AppImages.purpleLogo,
//                   height: size.height * 0.1,
//                   width: size.width * 0.3,
//                 ),
//               ),
//               const SizedBox(height: 20),
//               Text(
//                 AppLocalizations.of(context)!.letsGetStarted,
//                 style: textTheme(context).headlineSmall?.copyWith(
//                     color: colorScheme(context).onSurface,
//                     fontSize: 24,
//                     fontWeight: FontWeight.w600),
//               ),
//               const SizedBox(height: 20),
//               Center(
//                 child: Text(
//                   AppLocalizations.of(context)!.pleaseSelectYourRole,
//                   style: textTheme(context).bodyLarge?.copyWith(
//                       color: colorScheme(context).onSurface.withOpacity(0.8),
//                       fontWeight: FontWeight.w500),
//                 ),
//               ),
//               const SizedBox(height: 40),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   CustomUserCard(
//                     height: size.height * 0.18,
//                     width: size.width * 0.35,
//                     imagePath: AppImages.userImage,
//                     username: AppLocalizations.of(context)!.roleUser,
//                     defaultBackgroundColor:
//                         colorScheme(context).onSurface.withOpacity(0.3),
//                     onTapBackgroundColor: colorScheme(context).primary,
//                     textColor: colorScheme(context).surface,
//                     borderRadius: 12.0,
//                     ontap: () {
//                       roleProvider.selectRole("User");
//                     },
//                   ),
//                   CustomUserCard(
//                     height: size.height * 0.18,
//                     width: size.width * 0.35,
//                     imagePath: AppImages.professionalImage,
//                     username: AppLocalizations.of(context)!.roleProfessional,
//                     defaultBackgroundColor:
//                         colorScheme(context).onSurface.withOpacity(0.3),
//                     onTapBackgroundColor: colorScheme(context).primary,
//                     textColor: colorScheme(context).surface,
//                     borderRadius: 12.0,
//                     ontap: () {
//                       roleProvider.selectRole("Professional");
//                     },
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(left: 30),
//                     child: CustomUserCard(
//                       height: size.height * 0.18,
//                       width: size.width * 0.35,
//                       imagePath: AppImages.sellerAvatar,
//                       username: AppLocalizations.of(context)!.roleResponsible,
//                       defaultBackgroundColor:
//                           colorScheme(context).onSurface.withOpacity(0.3),
//                       onTapBackgroundColor: colorScheme(context).primary,
//                       textColor: colorScheme(context).surface,
//                       borderRadius: 12.0,
//                       ontap: () {
//                         roleProvider.selectRole("Responsible");
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 90),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: CustomButton(
//                   iconColor: colorScheme(context).primary,
//                   arrowCircleColor: colorScheme(context).surface,
//                   text: AppLocalizations.of(context)!.nextButton,
//                   backgroundColor: colorScheme(context).primary,
//                   onPressed: () {
//                     final selectedRole = roleProvider.selectedRole;
//                     if (selectedRole == null) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           backgroundColor: colorScheme(context).error,
//                           content: Text(
//                               "Please select your role before proceeding."),
//                         ),
//                       );
//                     } else {
//                       if (selectedRole == "User") {
//                         context.pushNamed(AppRoute.sigInMethodSelectionPage);
//                       } else if (selectedRole == "Professional") {
//                         context.pushNamed(AppRoute.sellerSignIn);
//                       } else if (selectedRole == "Responsible") {
//                         context.pushNamed(AppRoute.responsiblesignInPage);
//                       }
//                     }
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
