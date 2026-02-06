import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/streamflow_cubit.dart';
import '../cubit/streamflow_state.dart';
import 'package:intl/intl.dart';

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
          return Scaffold(
            body: Center(child: Text(state.message)),
          );
        }

        final loaded = state as StreamflowLoaded;
        final current =
            loaded.hourly.isNotEmpty ? loaded.hourly.first.value : 0.0;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Streamflow Forecast'),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Current Flow
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text(
                        'Current Streamflow',
                        style: TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${current.toStringAsFixed(2)} m³/s',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Thresholds
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Flood Thresholds'),
                      const SizedBox(height: 8),
                      Text('2-year: ${loaded.thresholds.two}'),
                      Text('5-year: ${loaded.thresholds.five}'),
                      Text('10-year: ${loaded.thresholds.ten}'),
                      Text('25-year: ${loaded.thresholds.twentyFive}'),
                      Text('50-year: ${loaded.thresholds.fifty}'),
                      Text('100-year: ${loaded.thresholds.hundred}'),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Daily Forecast
              const Text(
                '10-Day Average Forecast',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 8),

              ...loaded.daily.map((d) => ListTile(
                    title: Text(
                      DateFormat('EEE, MMM d').format(d.date),
                    ),
                    trailing: Text(
                      '${d.avgValue.toStringAsFixed(1)} m³/s',
                    ),
                  )),
            ],
          ),
        );
      },
    );
  }
}
