class SifarishPaymentModel {
  String? epaycode;
  String? paymentTransactionId;
  String? amount;
  int? esewaPaymentWard;
  String? esewaLoginUrl;
  String? esewaMerchantCode;
  String? esewaCallbackUrl;
  String? esewaProductName;

  SifarishPaymentModel(
      {this.epaycode,
      this.paymentTransactionId,
      this.amount,
      this.esewaPaymentWard,
      this.esewaLoginUrl,
      this.esewaMerchantCode,
      this.esewaCallbackUrl,
      this.esewaProductName});

  SifarishPaymentModel.fromJson(Map<String, dynamic> json) {
    epaycode = json['epaycode'];
    paymentTransactionId = json['payment_transaction_id'];
    amount = json['amount'];
    esewaPaymentWard = json['esewa_payment_ward'];
    esewaLoginUrl = json['esewa_login_url'];
    esewaMerchantCode = json['esewa_merchant_code'];
    esewaCallbackUrl = json['esewa_callback_url'];
    esewaProductName = json['esewa_product_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['epaycode'] = this.epaycode;
    data['payment_transaction_id'] = this.paymentTransactionId;
    data['amount'] = this.amount;
    data['esewa_payment_ward'] = this.esewaPaymentWard;
    data['esewa_login_url'] = this.esewaLoginUrl;
    data['esewa_merchant_code'] = this.esewaMerchantCode;
    data['esewa_callback_url'] = this.esewaCallbackUrl;
    data['esewa_product_name'] = this.esewaProductName;
    return data;
  }
}
