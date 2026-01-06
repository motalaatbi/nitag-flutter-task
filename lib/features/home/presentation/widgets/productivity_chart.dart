import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/helpers/date_time_helper.dart';
import '../../../../core/theme/colors_manager.dart';
import '../../../../core/theme/text_manager.dart';
import '../cubit/home_cubit.dart';

class ProductivityChart extends StatefulWidget {
  final List<MonthlyProductivity> monthlyStats;

  const ProductivityChart({super.key, required this.monthlyStats});

  @override
  State<ProductivityChart> createState() => _ProductivityChartState();
}

class _ProductivityChartState extends State<ProductivityChart> {
  int? _selectedBarIndex;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    if (widget.monthlyStats.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() {
          _selectedBarIndex = now.month - 1;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text('Productivity', style: TextManager.headingSmall)],
        ),
        const SizedBox(height: 16),
        Container(
          height: 250,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
          child: _buildBarChart(widget.monthlyStats),
        ),
      ],
    );
  }

  Widget _buildBarChart(List<MonthlyProductivity> stats) {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: 100,
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            getTooltipColor: (_) => ColorsManager.black,
            tooltipRoundedRadius: 8,
            tooltipPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final stat = stats[groupIndex];
              return BarTooltipItem(
                '${stat.percentage.toStringAsFixed(0)}%',
                TextManager.bodyMedium.copyWith(
                  color: ColorsManager.white,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 80,
              getTitlesWidget: (value, meta) {
                final stat = stats[value.toInt()];
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    DateTimeHelper.getMonthNameShort(stat.month),
                    style: TextManager.labelSmall.copyWith(color: ColorsManager.grey),
                  ),
                );
              },
            ),
          ),
          leftTitles: const AxisTitles(),
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
        ),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        barGroups: stats.asMap().entries.map((entry) {
          final index = entry.key;
          final stat = entry.value;

          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: stat.percentage,
                width: 22,
                color: ColorsManager.black,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                backDrawRodData: BackgroundBarChartRodData(
                  show: true,
                  toY: 100,
                  color: ColorsManager.greyLight,
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
