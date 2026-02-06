// import 'package:flutter/material.dart';
// import 'package:gas_flutter/core/constants/app_colors.dart';
// import 'package:gas_flutter/core/constants/asset_source.dart';
// import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';

// class ViewModel {
//   final String assetName;
//   final String title;
//   final String routes;
//   final IconData? icon;

//   ViewModel({
//     required this.assetName,
//     required this.title,
//     required this.routes,
//     this.icon,
//   });
// }

// class SifarishHomeScreen extends StatefulWidget {
//   const SifarishHomeScreen({super.key});

//   @override
//   State<SifarishHomeScreen> createState() => _SifarishHomeScreenState();
// }

// class _SifarishHomeScreenState extends State<SifarishHomeScreen> {
//   List<ViewModel> sifarishList = [
//     ViewModel(
//       assetName: AssetSource.appIconPng,
//       title: l10.personal,
//       routes: Routes.sifarisPersonalScreen,
//     ),
//     ViewModel(
//       assetName: AssetSource.appIconPng,
//       title: l10.family_member,
//       routes: .sifarishFamilyScreen,
//     ),
//     ViewModel(
//       assetName: AssetSource.appIconPng,
//       title: l10.sifaris,
//       routes: Routes.sifarishMainScreen,
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppbarWidget(
//         backgroundColor: AppColors.whiteColor.lightModeColor,
//         showBackButton: true,
//         title: 'Sifarish',
//       ),
//       body: ServicesHomeViewWidget(
//         list: sifarishList,
//       ),
//     );
//   }
// }
