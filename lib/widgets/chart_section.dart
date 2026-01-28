import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ChartSection extends StatefulWidget {
  const ChartSection({super.key});

  @override
  State<ChartSection> createState() => _ChartSectionState();
}

class _ChartSectionState extends State<ChartSection> {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: Theme.of(context).dividerColor.withValues(alpha: 0.1),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Filters Row
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  const Icon(Icons.filter_alt_outlined, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    'Filtros',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(width: 16),
                  _buildDropdownChip('Posições'),
                  const SizedBox(width: 8),
                  _buildDropdownChip('Classes'),
                  const SizedBox(width: 8),
                  _buildDropdownChip('Jan/2026'),
                  const SizedBox(width: 8),
                  Text(
                    'Limpar',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Chart Title
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.bar_chart),
                    const SizedBox(width: 8),
                    Text(
                      'Visualização: Barras',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const Icon(Icons.keyboard_arrow_down, size: 16),
                  ],
                ),
                Icon(
                  Icons.download,
                  size: 20,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Chart
            AspectRatio(aspectRatio: 1.6, child: BarChart(mainBarData())),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.search, size: 14, color: Colors.grey),
          const SizedBox(width: 4),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey),
        ],
      ),
    );
  }

  BarChartGroupData makeGroupData(
    int x,
    double y, {
    bool isTouched = false,
    Color? barColor,
    double width = 22,
    List<int> showTooltips = const [],
  }) {
    barColor ??= Theme.of(context).colorScheme.primary;
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: isTouched ? y + 1 : y,
          color: barColor,
          width: width,
          borderSide: isTouched
              ? BorderSide(color: Colors.yellow, width: 1)
              : const BorderSide(color: Colors.white, width: 0),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 10, // Max value
            color: Colors.transparent,
          ),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [barColor.withValues(alpha: 0.5), barColor],
          ),
        ),
      ],
      showingTooltipIndicators: showTooltips,
    );
  }

  List<BarChartGroupData> showingGroups() => List.generate(4, (i) {
    switch (i) {
      case 0:
        return makeGroupData(
          0,
          5.8,
          isTouched: i == touchedIndex,
          barColor: const Color(0xFF7E57C2),
        ); // Renda Fixa
      case 1:
        return makeGroupData(
          1,
          7.8,
          isTouched: i == touchedIndex,
          barColor: const Color(0xFF26A69A),
        ); // Renda Variável
      case 2:
        return makeGroupData(
          2,
          3.7,
          isTouched: i == touchedIndex,
          barColor: const Color(0xFFEC407A),
        ); // Exterior
      case 3:
        return makeGroupData(
          3,
          4.5,
          isTouched: i == touchedIndex,
          barColor: const Color(0xFF5C6BC0),
        ); // Prev Privada
      default:
        return throw Error();
    }
  });

  BarChartData mainBarData() {
    return BarChartData(
      barTouchData: BarTouchData(
        touchTooltipData: BarTouchTooltipData(
          getTooltipColor: (_) => Colors.blueGrey,
          getTooltipItem: (group, groupIndex, rod, rodIndex) {
            String weekDay;
            switch (group.x) {
              case 0:
                weekDay = 'Renda Fixa';
                break;
              case 1:
                weekDay = 'Renda Variável';
                break;
              case 2:
                weekDay = 'Exterior';
                break;
              case 3:
                weekDay = 'Previdência';
                break;
              default:
                throw Error();
            }
            return BarTooltipItem(
              '$weekDay\n',
              const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              children: <TextSpan>[
                TextSpan(
                  text: (rod.toY - 1).toString(),
                  style: const TextStyle(color: Colors.yellow, fontSize: 12),
                ),
              ],
            );
          },
        ),
        touchCallback: (FlTouchEvent event, barTouchResponse) {
          setState(() {
            if (!event.isInterestedForInteractions ||
                barTouchResponse == null ||
                barTouchResponse.spot == null) {
              touchedIndex = -1;
              return;
            }
            touchedIndex = barTouchResponse.spot!.touchedBarGroupIndex;
          });
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: getBottomTitles,
            reservedSize: 38,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            interval: 2,
            getTitlesWidget: leftTitles,
          ),
        ),
      ),
      borderData: FlBorderData(show: false),
      barGroups: showingGroups(),
      gridData: const FlGridData(show: true, drawVerticalLine: false),
    );
  }

  Widget leftTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Color(0xff7589a2),
      fontWeight: FontWeight.bold,
      fontSize: 10,
    );
    String text;
    if (value == 0) {
      text = '0';
    } else if (value == 2) {
      text = '2k';
    } else if (value == 4) {
      text = '4k';
    } else if (value == 6) {
      text = '6k';
    } else if (value == 8) {
      text = '8k';
    } else {
      return Container();
    }
    return Text(text, style: style);
  }

  Widget getBottomTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Colors.grey,
      fontWeight: FontWeight.bold,
      fontSize: 10,
    );
    Widget text;
    switch (value.toInt()) {
      case 0:
        text = const Text(
          'Renda\nFixa',
          style: style,
          textAlign: TextAlign.center,
        );
        break;
      case 1:
        text = const Text(
          'Renda\nVariável',
          style: style,
          textAlign: TextAlign.center,
        );
        break;
      case 2:
        text = const Text(
          'Exterior',
          style: style,
          textAlign: TextAlign.center,
        );
        break;
      case 3:
        text = const Text(
          'Previdência\nPrivada',
          style: style,
          textAlign: TextAlign.center,
        );
        break;
      default:
        text = const Text('', style: style);
        break;
    }
    return text;
  }
}
