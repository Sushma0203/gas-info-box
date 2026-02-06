import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/utils/parser.dart';
import 'package:gas_flutter/feature/weather/presentation/service/hiwat_river_service.dart';
import 'streamflow_state.dart';
import '../../domain/streamflow_thresholds.dart';

class StreamflowCubit extends Cubit<StreamflowState> {
  final StreamflowService service;

  StreamflowCubit(this.service) : super(StreamflowLoading());

  Future<void> loadStreamflow({
    required int comid,
    required DateTime date,
  }) async {
    emit(StreamflowLoading());

    try {
      final data = await service.fetchStreamflow(
        comid: comid,
        country: 'nepal',
        forecastDate: date,
      );

      final hourly = parseStreamflowFixed(
        List<String>.from(data['dates']),
        List.from(data['values']),
      );

      final daily = toDailyStreamflow(hourly);

      final thresholds = StreamflowThresholds(
        two: (data['two'] as num).toDouble(),
        five: (data['five'] as num).toDouble(),
        ten: (data['ten'] as num).toDouble(),
        twentyFive: (data['twentyfive'] as num).toDouble(),
        fifty: (data['fifty'] as num).toDouble(),
        hundred: (data['hundred'] as num).toDouble(),
      );

      emit(StreamflowLoaded(
        hourly: hourly,
        daily: daily,
        thresholds: thresholds,
      ));
    } catch (e) {
      emit(StreamflowError(e.toString()));
    }
  }
}
