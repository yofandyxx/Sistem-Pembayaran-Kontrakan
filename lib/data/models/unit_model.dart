class Unit {
  final String id;
  final String roomNumber;
  final String tenantName;
  final int rentPrice;
  bool isPaid;
  String? proofPath;

  Unit({
    required this.id,
    required this.roomNumber,
    required this.tenantName,
    required this.rentPrice,
    this.isPaid = false,
    this.proofPath,
  });
}