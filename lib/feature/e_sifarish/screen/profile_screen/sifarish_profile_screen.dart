// import 'package:flutter/material.dart';
// import 'package:sthaniya/app/appbar/mero_palika_appbar.dart';
// import 'package:sthaniya/core/constants/app_colors.dart';
// import 'package:sthaniya/features/e_sifarish/screen/profile_screen/sifaris_family_screen..dart';
// import 'package:sthaniya/features/e_sifarish/screen/profile_screen/sifaris_personal_screen.dart';

// import '../../../../core/services/app_localization_service.dart';

// class SifarishProfileScreen extends StatefulWidget {
//   const SifarishProfileScreen({super.key});

//   @override
//   State<SifarishProfileScreen> createState() => _SifarishProfileScreenState();
// }

// class _SifarishProfileScreenState extends State<SifarishProfileScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 2,
//       initialIndex: 0,
//       child: Scaffold(
//         appBar: MeroPalikaAppBar(
//           title: l10.profile,
//           bottom: TabBar(
//             indicatorColor: AppColors.primaryColor,
//             tabs: [
//               Tab(
//                 child: Text(
//                   l10.my_information,
//                   style: Theme.of(context)
//                       .textTheme
//                       .bodyMedium!
//                       .copyWith(color: AppColors.blackColor),
//                 ),
//               ),
//               Tab(
//                 child: Text(
//                   l10.parent_information,
//                   style: Theme.of(context)
//                       .textTheme
//                       .bodyMedium!
//                       .copyWith(color: AppColors.blackColor),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         body: TabBarView(
//           children: [
//             SifarishPersonalScreen(),
//             SifarishFamilyScreen(),
//           ],
//         ),
//       ),
//     );
//   }
// }
