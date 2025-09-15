class Booking {
  final String id;
  final String lotId;
  final String spotId;
  final DateTime start;
  final DateTime end;
  final String status;

  Booking({
    required this.id,
    required this.lotId,
    required this.spotId,
    required this.start,
    required this.end,
    required this.status,
  });

  factory Booking.fromMap(String id, Map<String, dynamic> m) => Booking(
    id: id,
    lotId: m['lotId'] as String,
    spotId: m['spotId'] as String,
    start: (m['start'] as DateTime?) ?? DateTime.parse(m['start'].toDate().toString()),
    end: (m['end'] as DateTime?) ?? DateTime.parse(m['end'].toDate().toString()),
    status: (m['status'] as String?) ?? 'reserved',
  );

  Map<String, dynamic> toMap() => {
    'lotId': lotId,
    'spotId': spotId,
    'start': start.toUtc(),
    'end': end.toUtc(),
    'status': status,
  };
}