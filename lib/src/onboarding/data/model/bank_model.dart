class BankDetails {
  final String accountNumber;
  final String ifsc;
  final bool primary;
  final String bankName;

  BankDetails({
    required this.accountNumber,
    required this.ifsc,
    required this.primary,
    required this.bankName,
  });

  /// Converts the `BankDetails` object into a JSON.
  Map<String, dynamic> toJson() {
    return {
      "accountNumber": accountNumber,
      "ifsc": ifsc,
      "primary": primary,
      "bankName": bankName,
    };
  }

  /// Creates a `BankDetails` from a JSON-.
  factory BankDetails.fromJson(Map<String, dynamic> json) {
    return BankDetails(
      accountNumber: json['accountNumber'],
      ifsc: json['ifsc'],
      primary: json['primary'],
      bankName: json['bankName'],
    );
  }
}
