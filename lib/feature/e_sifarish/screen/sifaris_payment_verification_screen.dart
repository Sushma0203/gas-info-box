// import 'dart:developer';

// import 'package:esewa_flutter_sdk/esewa_config.dart';
// import 'package:esewa_flutter_sdk/esewa_flutter_sdk.dart';
// import 'package:esewa_flutter_sdk/esewa_payment.dart';
// import 'package:esewa_flutter_sdk/esewa_payment_success_result.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
// import 'package:gas_flutter/feature/e_sifarish/screen/sifarish_payment_screen.dart';
// import 'package:url_launcher/url_launcher.dart';
// import '../../../../../../../core/constants/app_colors.dart';

// class SifarishPaymentVerificationScreen extends StatefulWidget {
//   final SifarPayment pendingTaxModel;

//   const SifarishPaymentVerificationScreen(
//       {super.key, required this.pendingTaxModel});

//   @override
//   State<SifarishPaymentVerificationScreen> createState() =>
//       SifarishPaymentVerificationScreenState();
// }

// class SifarishPaymentVerificationScreenState
//     extends State<SifarishPaymentVerificationScreen> {
//   @override
//   void initState() {
//     super.initState();
//   }

//   String? _paymentMethod;
//   bool didAgree = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppbarWidget(
//         showBackButton: true,
//         title: 'भुक्तानी प्रमाणीकरण',
//       ),
//       body: Column(
//         children: [
//           PendingTaxCardWidget(
//             pendingTaxModel: PendingTaxModel(
//               paymentModel: widget.pendingTaxModel,
//               didAgree: didAgree,
//               onCheckBoxClick: (bool? value) {
//                 setState(() {
//                   didAgree = !didAgree;
//                 });
//               },
//             ),
//           ),
//           ScreenPadding(child: _buildPaymentMethods()),
//           Spacer(),
//           ScreenPadding(
//             child: BlocListener<VerifyTaxBloc, VerifyTaxStateImp>(
//               listener: (context, state) {
//                 if (state.status == VerifyTaxStatus.success) {
//                   if (_paymentMethod == AppConstants.esewa) {
//                     _initiateEsewaPayment(
//                       state.esewaPaymentModel,
//                     );
//                   }
//                 } else if (state.status == VerifyTaxStatus.failure) {
//                   showErrorToast(
//                     msg: state.failure?.message ?? l10.somethingWrong,
//                   );
//                 }
//                 if (state.status == VerifyTaxStatus.paid) {
//                   locator<NavigationService>().goBack();
//                   context.read<UnPaidTaxBloc>().add(FetchUnPaidTaxEvent());
//                   context.read<TaxPaidBloc>().add(FetchPaidTaxEvent());
//                 }
//               },
//               child: CustomButton(
//                 btnTitle: l10.proceed,
//                 onPressed: () {
//                   if (didAgree && _paymentMethod != null) {
//                     if (_paymentMethod == AppConstants.esewa) {
//                       TaxPendingModel pendingModel = widget.pendingTaxModel;
//                       VerifyTaxModel data = VerifyTaxModel(
//                         amount: pendingModel.remaining!,
//                         calcId: pendingModel.calcId.toString(),
//                         epaycode: AppConstants.esewa,
//                         taxTypeId: pendingModel.taxTypeId,
//                       );
//                       BlocProvider.of<VerifyTaxBloc>(context)
//                           .add(VerifyTaxPaymentEvent(data: data));
//                     } else if (_paymentMethod == AppConstants.connectIps) {
//                       launchUrl(
//                         Uri.parse(
//                           "https://connectips.com:7443/connectipswebgw/loginpage",
//                         ),
//                       );
//                     }
//                   } else {
//                     showCustomDialog(msg: l10.accept_payment_note);
//                   }
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPaymentMethods() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         25.verticalSpace,
//         Text(
//           l10.pay_with,
//           style: Theme.of(context).textTheme.bodyMedium!.copyWith(
//                 fontSize: 15.sp,
//                 color: AppColors.blackColor,
//               ),
//         ),
//         15.verticalSpace,
//         BlocBuilder<PaymentTypeBloc, PaymentTypeStateImpl>(
//           builder: (context, state) {
//             if (state.status == PaymentTypeStatus.initial ||
//                 state.status == PaymentTypeStatus.loading) {
//               return LoadingView();
//             }
//             if (state.status == PaymentTypeStatus.failure) {
//               return ErrorView(
//                   errorText: l10.somethingWrong,
//                   onBtnTryAgainClick: () {
//                     context
//                         .read<PaymentTypeBloc>()
//                         .add(FetchPaymentTypeEvent());
//                   });
//             }
//             if (state.status == PaymentTypeStatus.success &&
//                 state.paymentType.isEmpty) {
//               return NoDataFoundView();
//             }
//             if (state.status == PaymentTypeStatus.success &&
//                 state.paymentType.isNotEmpty) {
//               return Row(
//                 children: [
//                   if (state.paymentType
//                       .any((e) => e.code == AppConstants.esewa)) ...[
//                     _buildPaymentCard(
//                       onTap: () {
//                         _paymentMethod = AppConstants.esewa;
//                         setState(() {});
//                       },
//                       assetName: AppAssets.esewa_png,
//                       isSelected: _paymentMethod == AppConstants.esewa,
//                     ),
//                     20.horizontalSpace,
//                   ],
//                   if (state.paymentType
//                       .any((e) => e.code == AppConstants.connectIps)) ...[
//                     _buildPaymentCard(
//                       onTap: () {
//                         _paymentMethod = AppConstants.connectIps;
//                         setState(() {});
//                       },
//                       assetName: AppAssets.connectIpsLogo,
//                       isSelected: _paymentMethod == AppConstants.connectIps,
//                     ),
//                   ],
//                 ],
//               );
//             } else {
//               return SizedBox.shrink();
//             }
//           },
//         ),
//       ],
//     );
//   }

//   Widget _buildPaymentCard(
//       {required VoidCallback onTap,
//       required String assetName,
//       bool isSelected = false}) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//           boxShadow: const [
//             BoxShadow(
//               color: Color.fromRGBO(0, 0, 0, 0.05),
//               blurRadius: 16.0,
//               spreadRadius: 2.0,
//               offset: Offset(5, 5),
//             ),
//           ],
//           border: Border.all(
//             color: isSelected ? AppColors.primaryColor : Colors.transparent,
//           ),
//           borderRadius: BorderRadius.circular(5.0),
//           color: Theme.of(context).cardColor,
//         ),
//         child: (assetName.endsWith('.svg'))
//             ? SvgPicture.asset(
//                 assetName,
//                 height: 50.h,
//                 width: 70.h,
//                 fit: BoxFit.contain,
//               )
//             : Image.asset(
//                 assetName,
//                 height: 50.h,
//                 width: 70.w,
//               ),

//         // Image.asset(
//         //   assetName,
//         //   height: 50.h,
//         //   width: 70.w,
//         // ),
//       ),
//     );
//   }

//   void _initiateEsewaPayment(EsewaPaymentModel data) {
//     try {
//       EsewaFlutterSdk.initPayment(
//         esewaConfig: EsewaConfig(
//           environment: Environment.test,
//           clientId: "JB0BBQ4aD0UqIThFJwAKBgAXEUkEGQUBBAwdOgABHD4DChwUAB0R",
//           secretId: "BhwIWQQADhIYSxILExMcAgFXFhcOBwAKBgAXEQ==",
//         ),
//         esewaPayment: EsewaPayment(
//           productId: data.transactionId!,
//           productName: data.productName!,
//           productPrice: widget.pendingTaxModel.remaining!,
//           // productPrice: '10',
//           callbackUrl: data.paymentCredentials!.esewaCallbackUrl,
//           ebpNo: data.transactionId,
//         ),
//         onPaymentSuccess: (EsewaPaymentSuccessResult data) {
//           showToast(msg: " Payment Successful");
//           log(data.totalAmount);
//           log(data.refId);
//           context.read<VerifyTaxBloc>().add(VerifyTaxPaymentDoneEvent(
//               verifyTaxPaymentModel: VerifyTaxModel(
//                   calcId: widget.pendingTaxModel.calcId.toString(),
//                   amount: data.totalAmount,
//                   transactionId: data.refId,
//                   epaycode: AppConstants.esewa,
//                   taxTypeId: widget.pendingTaxModel.taxTypeId)));
//         },
//         onPaymentFailure: (data) {
//           showToast(msg: "Payment Failed");
//         },
//         onPaymentCancellation: (data) {
//           debugPrint(":::CANCELLATION::: => $data");
//           showToast(msg: "Payment cancelled");
//         },
//       );
//     } on Exception catch (e) {
//       debugPrint("EXCEPTION : ${e.toString()}");
//     }
//   }
// }
