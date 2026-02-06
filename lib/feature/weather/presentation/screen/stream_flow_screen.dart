import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:intl/intl.dart';
import '../cubit/streamflow_cubit.dart';
import '../cubit/streamflow_state.dart';

class StreamflowScreen extends StatelessWidget {
  const StreamflowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StreamflowCubit, StreamflowState>(
      builder: (context, state) {
        if (state is StreamflowLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is StreamflowError) {
          return Scaffold(body: Center(child: Text(state.message)));
        }

        final loaded = state as StreamflowLoaded;

        return Scaffold(
          backgroundColor: const Color.fromARGB(255, 14, 93, 146),
          appBar: AppbarWidget(
            title: isEnglish ? 'Streamflow Broadcast' : 'नदीको प्रवाह',
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.pushNamed(context, RouteName.weatherBroadcastScreen);
            },
            backgroundColor: Colors.white,
            child: const Icon(
              Icons.cloud_queue,
              color: Colors.blue,
            ),
          ),
          body: SafeArea(
            child: ListView(
              children: [
                const SizedBox(height: 12),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "Streamflow",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 12),
                buildMapCard(),
                const SizedBox(height: 16),
                const Center(
                  child: Text("Bagmati Khola",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 4),
                const Center(
                  child: Text("Streamflow (m³/s)",
                      style: TextStyle(color: Colors.white70)),
                ),
                const SizedBox(height: 6),
                Center(
                  child: Text(
                    DateFormat('EEE, MMM d, yyyy')
                        .format(loaded.hourly.first.time),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(height: 16),
                buildChart(loaded),
                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      },
    );
  }

  // ---------------- MAP ----------------

  Widget buildMapCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      height: 190,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage('assets/map.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [Positioned(bottom: 12, left: 12, child: buildLegend())],
      ),
    );
  }

  Widget buildLegend() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LegendItem(color: Colors.red, text: "High"),
          LegendItem(color: Colors.orange, text: "Medium"),
          LegendItem(color: Colors.yellow, text: "Low"),
          LegendItem(color: Colors.blue, text: "Normal"),
        ],
      ),
    );
  }

  // ---------------- CHART ----------------

  Widget buildChart(StreamflowLoaded loaded) {
    final values = loaded.hourly.map((e) => e.value).toList();
    double maxVal = values.reduce((a, b) => a > b ? a : b);
    double chartMaxY = maxVal < 1 ? 10 : maxVal * 1.2;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
        ),
      ),
      child: Column(
        children: [
          const Text("Hourly Streamflow Forecast",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          SizedBox(
            height: 220,
            child: LineChart(
              LineChartData(
                minY: 0,
                maxY: chartMaxY,
                gridData: FlGridData(
                  show: true,
                  horizontalInterval: chartMaxY / 5,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: Colors.white.withOpacity(0.15),
                    strokeWidth: 1,
                  ),
                ),
                borderData: FlBorderData(show: false),
                titlesData: buildTitles(loaded),
                lineBarsData: [
                  LineChartBarData(
                    isCurved: false,
                    barWidth: 5,
                    gradient: const LinearGradient(
                        colors: [Colors.white, Colors.cyanAccent]),
                    spots: List.generate(
                      loaded.hourly.length,
                      (i) => FlSpot(i.toDouble(), loaded.hourly[i].value),
                    ),
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, bar, index) =>
                          FlDotCirclePainter(
                        radius: 3,
                        color: Colors.white,
                        strokeWidth: 1,
                        strokeColor: Colors.blue,
                      ),
                    ),
                    belowBarData: BarAreaData(show: false),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  FlTitlesData buildTitles(StreamflowLoaded loaded) {
    return FlTitlesData(
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 36,
          getTitlesWidget: (value, meta) => Text(
            value.toInt().toString(),
            style: const TextStyle(color: Colors.white70, fontSize: 10),
          ),
        ),
      ),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          interval: 4,
          getTitlesWidget: (value, meta) {
            int i = value.toInt();
            if (i >= loaded.hourly.length) return const SizedBox();
            return Text(
              DateFormat('ha').format(loaded.hourly[i].time),
              style: const TextStyle(color: Colors.white70, fontSize: 10),
            );
          },
        ),
      ),
      topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
    );
  }
}

class LegendItem extends StatelessWidget {
  final Color color;
  final String text;
  const LegendItem({super.key, required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Container(width: 12, height: 12, color: color),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
