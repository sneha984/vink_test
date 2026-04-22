class SaleModel {
  final String invoiceNo;
  final String customerName;
  final String status;
  final double amount;
  final String date; // ✅ ADD THIS

  SaleModel({
    required this.invoiceNo,
    required this.customerName,
    required this.status,
    required this.amount,
    required this.date,
  });

  factory SaleModel.fromJson(Map<String, dynamic> json) {
    return SaleModel(
      invoiceNo: json['VoucherNo'] ?? "",
      customerName: json['CustomerName'] ?? "",
      status: json['Status'] ?? "",
      amount: (json['GrandTotal'] ?? 0).toDouble(),
      date: json['Date'] ?? "",
    );
  }
}
