import 'fraud_risk_model.dart';

final FraudTransaction mockFraudTransaction = FraudTransaction(
  transactionId: "TX001",
  recipientName: "Ayodele Curtis",
  amount: 250000000,
  location: FraudLocation(name: "GRA, Port Harcourt", lat: 4.8156, lng: 7.0498),

  fraudRisk: FraudRisk(
    score: 82,
    level: "HIGH",
    reasons: [
      "High fraud report in this area",
      "First-time recipient",
      "Amount higher than usual",
    ],
  ),
);
