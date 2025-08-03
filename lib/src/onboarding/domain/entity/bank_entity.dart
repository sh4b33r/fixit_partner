class BankDetails {
  final String accountNumber;
  final String ifsc;
  bool primary;
  final String bankName;

  BankDetails(
      {required this.accountNumber,
      required this.ifsc,
      this.primary = true,
      required this.bankName});
}
