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
            // Chart Title
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Icon(
                        Icons.bar_chart,
                        color: Theme.of(context).iconTheme.color,
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Visualização: Barras',
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.keyboard_arrow_down, size: 16),
                    ],
                  ),
                ),
                Icon(
                  Icons.download,
                  size: 20,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Posições • Agrupado por classes • Jan/2026',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey,
                  fontSize: 10,
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Chart
            AspectRatio(aspectRatio: 1.6, child: BarChart(mainBarData())),
          ],
        ),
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
              ? const BorderSide(color: Colors.white, width: 1)
              : const BorderSide(color: Colors.transparent),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 10, // Max value
            color: Colors.white.withValues(alpha: 0.05),
          ),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [barColor.withValues(alpha: 0.5), barColor],
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(6),
            topRight: Radius.circular(6),
          ),
        ),
      ],
      showingTooltipIndicators: showTooltips,
    );
  }

  List<BarChartGroupData> showingGroups() => List.generate(5, (i) {
    switch (i) {
      case 0: // Renda Fixa
        return makeGroupData(
          0,
          5.8,
          isTouched: i == touchedIndex,
          barColor: const Color(0xFF7E57C2), // Purple
        );
      case 1: // Renda Variável
        return makeGroupData(
          1,
          7.8,
          isTouched: i == touchedIndex,
          barColor: Colors.blueGrey, // Grey/Blueish
        );
      case 2: // Exterior
        return makeGroupData(
          2,
          3.7,
          isTouched: i == touchedIndex,
          barColor: const Color(0xFFEC407A), // Pink
        );
      case 3: // Prev Privada
        return makeGroupData(
          3,
          4.9,
          isTouched: i == touchedIndex,
          barColor: const Color(0xFF5C6BC0), // Indigo
        );
      case 4: // Criptomoeda
        return makeGroupData(
          4,
          7.5,
          isTouched: i == touchedIndex,
          barColor: const Color(0xFF26A69A), // Cyan/Teal
        );
      default:
        return throw Error();
    }
  });

  BarChartData mainBarData() {
    return BarChartData(
      barTouchData: BarTouchData(
        touchTooltipData: BarTouchTooltipData(
          getTooltipColor: (_) => const Color(0xFF1E2235),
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
              case 4:
                weekDay = 'Criptomoeda';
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
                  text: (rod.toY).toStringAsFixed(1).replaceAll('.', ',') + 'k',
                  style: TextStyle(
                    color: rod.color,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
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
            reservedSize: 42,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 28,
            interval: 2,
            getTitlesWidget: leftTitles,
          ),
        ),
      ),
      borderData: FlBorderData(show: false),
      barGroups: showingGroups(),
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        getDrawingHorizontalLine: (value) => FlLine(
          color: Colors.white.withValues(alpha: 0.05),
          strokeWidth: 1,
          dashArray: [5, 5],
        ),
      ),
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
      text = '';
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
      fontSize: 9,
      fontWeight: FontWeight.w500,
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
      case 4:
        text = const Text(
          'Criptomoeda',
          style: style,
          textAlign: TextAlign.center,
        );
        break;
      default:
        text = const Text('', style: style);
        break;
    }
    return Padding(padding: const EdgeInsets.only(top: 8.0), child: text);
  }
}
