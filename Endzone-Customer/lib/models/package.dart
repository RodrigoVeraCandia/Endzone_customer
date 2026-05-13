class PackageStatusEvent {
  final PackageStatus status;
  final DateTime date;

  const PackageStatusEvent({required this.status, required this.date});
}

enum PackageStatus {
  pending,
  inPudo,
  delivered,
  returnRequested,
  returned,
}

extension PackageStatusExt on PackageStatus {
  String get label {
    switch (this) {
      case PackageStatus.pending:
        return 'Pending';
      case PackageStatus.inPudo:
        return 'At Endzone';
      case PackageStatus.delivered:
        return 'Delivered';
      case PackageStatus.returnRequested:
        return 'Return Requested';
      case PackageStatus.returned:
        return 'Returned';
    }
  }

  bool get isActive =>
      this == PackageStatus.inPudo || this == PackageStatus.returnRequested;

  bool get canRequestReturn => this == PackageStatus.inPudo;
}

class Package {
  final String id;
  final String customerId;
  final String trackingId;
  final String? orderNumber;   // e.g. ORD-2024-0115
  final String? reference;    // customer / supplier reference
  final PackageStatus status;
  final DateTime arrivalDate;
  final DateTime expiryDate;
  final List<PackageStatusEvent> statusHistory;
  final String? photoUrl;

  const Package({
    required this.id,
    required this.customerId,
    required this.trackingId,
    this.orderNumber,
    this.reference,
    required this.status,
    required this.arrivalDate,
    required this.expiryDate,
    this.statusHistory = const [],
    this.photoUrl,
  });

  int get daysLeft {
    final now = DateTime.now();
    return expiryDate.difference(now).inDays;
  }

  bool get isExpiringSoon => daysLeft <= 2 && status == PackageStatus.inPudo;
}
