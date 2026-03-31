class PricePredictionModel {
  const PricePredictionModel({
    required this.crop,
    required this.region,
    required this.source,
    required this.currentPrice,
    required this.forecastPrice,
    required this.confidence,
    required this.recommendation,
    required this.historical,
    required this.predicted,
    required this.insight,
  });

  final String crop;
  final String region;
  final String source;
  final double currentPrice;
  final double forecastPrice;
  final double confidence;
  final String recommendation;
  final List<double> historical;
  final List<double> predicted;
  final String insight;
}
