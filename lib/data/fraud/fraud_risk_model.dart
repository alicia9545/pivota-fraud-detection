class FraudLocation {
  final String name;
  final double lat;
  final double lng;

  FraudLocation({
    required this.name, 
    required this.lat, 
    required this.lng,
    });
}

class FraudRisk {
  final int score;
  final String level;
  final List<String> reasons;

  FraudRisk({
    required this.score, 
    required this.level, 
    required this.reasons,
    });
}

class FraudTransaction {
  final String transactionId;
  final String recipientName;
  final double amount;
  final FraudLocation location;
  final FraudRisk fraudRisk;

  FraudTransaction({
    required this.transactionId,
    required this.recipientName,
    required this.amount,
    required this.location,
    required this.fraudRisk,
  });
}
