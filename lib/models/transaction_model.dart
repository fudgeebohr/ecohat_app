class TransactionRecord {
  final String itemName;
  final int points;
  final DateTime date;
  final String type; // 'earned' or 'redeemed'

  TransactionRecord({
    required this.itemName,
    required this.points,
    required this.date,
    required this.type,
  });
}