import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_breakpoints.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/price_prediction_model.dart';
import '../../../core/services/providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/chart_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class PricePredictionScreen extends ConsumerWidget {
  const PricePredictionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final predictions = ref.watch(predictionsProvider);
    final isMobile = MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;

    return ResponsiveScaffold.admin(
      title: 'AI Price Prediction',
      currentRoute: '/admin/predictions',
      body: SingleChildScrollView(
        child: Column(
          children: [
            SectionHeader(
              title: 'Forecast Dashboard',
              subtitle:
                  'Mock ML-based pricing intelligence with realistic decision support.',
              action: Wrap(
                spacing: AppSpacing.sm,
                children: const [
                  Chip(label: Text('Global')),
                  Chip(label: Text('Regional')),
                  Chip(label: Text('Bayad Source')),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: predictions.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isMobile ? 1 : 2,
                crossAxisSpacing: AppSpacing.lg,
                mainAxisSpacing: AppSpacing.lg,
                childAspectRatio: isMobile ? 1.6 : 1.4,
              ),
              itemBuilder: (context, index) =>
                  _PredictionCard(prediction: predictions[index]),
            ),
            const SizedBox(height: AppSpacing.xl),
            ChartCard(
              title: 'Historical vs Predicted',
              subtitle: 'Multi-crop price movement across analysis windows',
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  lineBarsData: [
                    for (final prediction in predictions.take(3))
                      LineChartBarData(
                        isCurved: true,
                        barWidth: 3,
                        color: _colorFor(prediction.crop),
                        spots: [
                          for (var i = 0;
                              i <
                                  prediction.historical.length +
                                      prediction.predicted.length;
                              i++)
                            FlSpot(
                              i.toDouble(),
                              [...prediction.historical, ...prediction.predicted][i],
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Market Insights Panel',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    for (final item in predictions)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(
                          backgroundColor: _colorFor(item.crop),
                        ),
                        title: Text('${item.crop} • ${item.recommendation}'),
                        subtitle: Text(item.insight),
                        trailing:
                            Text('${(item.confidence * 100).toStringAsFixed(0)}%'),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _colorFor(String crop) {
    switch (crop) {
      case 'Sesame':
        return AppColors.primary;
      case 'Corn':
        return AppColors.warning;
      case 'Wheat':
        return AppColors.info;
      default:
        return AppColors.secondary;
    }
  }
}

class _PredictionCard extends StatelessWidget {
  const _PredictionCard({required this.prediction});

  final PricePredictionModel prediction;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    prediction.crop,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                Chip(label: Text(prediction.recommendation)),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text('${prediction.region} • ${prediction.source}'),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Current: ${AppFormatters.currency.format(prediction.currentPrice)}',
            ),
            Text(
              'Forecast: ${AppFormatters.currency.format(prediction.forecastPrice)}',
            ),
            const SizedBox(height: AppSpacing.md),
            LinearProgressIndicator(value: prediction.confidence),
            const SizedBox(height: AppSpacing.sm),
            Text('Confidence ${(prediction.confidence * 100).toStringAsFixed(0)}%'),
          ],
        ),
      ),
    );
  }
}
