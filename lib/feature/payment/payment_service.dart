import 'dart:developer';

// import 'package:esewa_flutter_sdk/esewa_config.dart';
// import 'package:esewa_flutter_sdk/esewa_flutter_sdk.dart';
// import 'package:esewa_flutter_sdk/esewa_payment.dart';
// import 'package:esewa_flutter_sdk/esewa_payment_success_result.dart';
import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/model/payment_model.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';

// / FUNC::: [initiateEsewaPayment] ::: It initilized the eSewa SDk to open eSewa CrossPlatform on App,
// / Needed to pass eSewaPayMentModel which Contain Transaction Detail And eSewa payment crediential ,
// / Like:- Live Client_Id, secret_Id, Enviroment,
// / Needed To Pass procuct Price,
// / For Now eSewaConfig pointed to Test
// / if Needed to point Live change Enviroment To live and pass the client_id and secret_id provided by API or Project Owner,
// / Above things Are Needed to be consider on handeling eSewa initlization,
// void initiateEsewaPayment({
//   required EsewaPaymentModel paymentModel,
//   required Function(EsewaPaymentSuccessResult data) onSuccess,
//   required String productPrice,
// }) {
//   try {
//     EsewaFlutterSdk.initPayment(
//       esewaConfig: EsewaConfig(
//         environment: Environment.test,
//         clientId: "JB0BBQ4aD0UqIThFJwAKBgAXEUkEGQUBBAwdOgABHD4DChwUAB0R",
//         secretId: "BhwIWQQADhIYSxILExMcAgFXFhcOBwAKBgAXEQ==",
//       ),
//       esewaPayment: EsewaPayment(
//         productId: paymentModel.transactionId!,
//         productName: paymentModel.productName!,
//         productPrice: productPrice,
//         callbackUrl: paymentModel.paymentCredentials?.esewaCallbackUrl ?? "",
//         ebpNo: paymentModel.transactionId,
//       ),
//       onPaymentSuccess: (EsewaPaymentSuccessResult data) {
//         onSuccess(data);

//         // showToast(msg: " Payment Successful");
//         log(data.totalAmount);
//         log(data.refId);
//       },
//       onPaymentFailure: (data) {
//         showErrorToast(message: "Payment Failed");
//       },
//       onPaymentCancellation: (data) {
//         debugPrint(":::CANCELLATION::: => $data");
//         showErrorToast(message: "Payment cancelled");
//       },
//     );
//   } on Exception catch (e) {
//     debugPrint("EXCEPTION : ${e.toString()}");
//   }
// }
