class PaymentModel {
  final String paymentId;
  final String method;
  final double amount;
  final bool success;

  PaymentModel({
    required this.paymentId,
    required this.method,
    required this.amount,
    required this.success,
  });
}
