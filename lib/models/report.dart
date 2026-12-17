enum ReportStatus { pending, resolved, dismissed }

class Report {
  final String id;
  final String propertyId;
  final String userId;
  final String reason;
  final DateTime createdAt;
  final ReportStatus status;

  const Report({
    required this.id,
    required this.propertyId,
    required this.userId,
    required this.reason,
    required this.createdAt,
    this.status = ReportStatus.pending,
  });
}
