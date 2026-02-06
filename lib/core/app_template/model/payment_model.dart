// class EsewaPaymentModel {
//   bool? status;
//   int? statusCode;
//   String? message;
//   dynamic taxpayerPaymentWard;
//   dynamic esewaPaymentWard;
//   String? esewaClientId;
//   String? esewaClientSecret;
//   String? paymentTransactionId;
//   dynamic esewaCallbackUrl;
//   String? esewaProductName;
//   dynamic amount;

//   EsewaPaymentModel(
//       {this.status,
//       this.statusCode,
//       this.message,
//       this.taxpayerPaymentWard,
//       this.esewaPaymentWard,
//       this.esewaClientId,
//       this.esewaClientSecret,
//       this.paymentTransactionId,
//       this.esewaCallbackUrl,
//       this.esewaProductName,
//       this.amount});

//   EsewaPaymentModel.fromJson(Map<String, dynamic> json) {
//     status = json['status'];
//     statusCode = json['status_code'];
//     message = json['message'];
//     taxpayerPaymentWard = json['taxpayer_payment_ward'];
//     esewaPaymentWard = json['esewa_payment_ward'];
//     esewaClientId = json['esewa_client_id'];
//     esewaClientSecret = json['esewa_client_secret'];
//     paymentTransactionId = json['payment_transaction_id'];
//     esewaCallbackUrl = json['esewa_callback_url'];
//     esewaProductName = json['esewa_product_name'];
//     amount = json['amount'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['status'] = this.status;
//     data['status_code'] = this.statusCode;
//     data['message'] = this.message;
//     data['taxpayer_payment_ward'] = this.taxpayerPaymentWard;
//     data['esewa_payment_ward'] = this.esewaPaymentWard;
//     data['esewa_client_id'] = this.esewaClientId;
//     data['esewa_client_secret'] = this.esewaClientSecret;
//     data['payment_transaction_id'] = this.paymentTransactionId;
//     data['esewa_callback_url'] = this.esewaCallbackUrl;
//     data['esewa_product_name'] = this.esewaProductName;
//     data['amount'] = this.amount;
//     return data;
//   }
// }

class EsewaPaymentModel {
  bool? status;
  PaymentCredentials? paymentCredentials;
  String? productName;
  String? transactionId;

  EsewaPaymentModel(
      {this.status,
      this.paymentCredentials,
      this.productName,
      this.transactionId});

  EsewaPaymentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    paymentCredentials = json['paymentCredentials'] != null
        ? new PaymentCredentials.fromJson(json['paymentCredentials'])
        : null;
    productName = json['product_name'];
    transactionId = json['transaction_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.paymentCredentials != null) {
      data['paymentCredentials'] = this.paymentCredentials!.toJson();
    }
    data['product_name'] = this.productName;
    data['transaction_id'] = this.transactionId;
    return data;
  }
}

class PaymentCredentials {
  int? id;
  int? clientId;
  int? esewaPaymentWard;
  String? esewaLoginUrl;
  String? esewaWebVerificationUrl;
  String? esewaSuccessUrl;
  String? esewaFailureUrl;
  String? esewaMerchantCode;
  String? esewaMerchantKey;
  String? esewaMerchantSecret;
  String? esewaTransactionDetailsUrl;
  bool? isActive;
  String? createdAt;
  String? updatedAt;
  String? esewaCallbackUrl;

  PaymentCredentials(
      {this.id,
      this.clientId,
      this.esewaPaymentWard,
      this.esewaLoginUrl,
      this.esewaWebVerificationUrl,
      this.esewaSuccessUrl,
      this.esewaFailureUrl,
      this.esewaMerchantCode,
      this.esewaMerchantKey,
      this.esewaMerchantSecret,
      this.esewaTransactionDetailsUrl,
      this.isActive,
      this.createdAt,
      this.updatedAt,
      this.esewaCallbackUrl});

  PaymentCredentials.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    clientId = json['client_id'];
    esewaPaymentWard = json['esewa_payment_ward'];
    esewaLoginUrl = json['esewa_login_url'];
    esewaWebVerificationUrl = json['esewa_web_verification_url'];
    esewaSuccessUrl = json['esewa_success_url'];
    esewaFailureUrl = json['esewa_failure_url'];
    esewaMerchantCode = json['esewa_merchant_code'];
    esewaMerchantKey = json['esewa_merchant_key'];
    esewaMerchantSecret = json['esewa_merchant_secret'];
    esewaTransactionDetailsUrl = json['esewa_transaction_details_url'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    esewaCallbackUrl = json['esewa_callback_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['client_id'] = this.clientId;
    data['esewa_payment_ward'] = this.esewaPaymentWard;
    data['esewa_login_url'] = this.esewaLoginUrl;
    data['esewa_web_verification_url'] = this.esewaWebVerificationUrl;
    data['esewa_success_url'] = this.esewaSuccessUrl;
    data['esewa_failure_url'] = this.esewaFailureUrl;
    data['esewa_merchant_code'] = this.esewaMerchantCode;
    data['esewa_merchant_key'] = this.esewaMerchantKey;
    data['esewa_merchant_secret'] = this.esewaMerchantSecret;
    data['esewa_transaction_details_url'] = this.esewaTransactionDetailsUrl;
    data['is_active'] = this.isActive;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['esewa_callback_url'] = this.esewaCallbackUrl;
    return data;
  }
}
