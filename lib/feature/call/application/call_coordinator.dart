import 'package:gas_flutter/core/service/socket/socket_service.dart';
import 'package:gas_flutter/feature/call/data/manager/call_media_manager.dart';
import 'package:gas_flutter/feature/call/data/repository/call_repository_impl.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_participant.dart';
import 'package:gas_flutter/feature/call/presentation/cubit/call_cubit.dart';
import 'package:gas_flutter/feature/call/presentation/service/call_tone_manager.dart';

class CallCoordinator {
  CallCoordinator._() : this._internal(CallToneManager());

  CallCoordinator._internal(CallToneManager toneManager)
      : cubit = CallCubit(
          repository: CallRepositoryImpl(
            socketService: SocketService.instance,
            mediaManager: CallMediaManager(),
          ),
          toneManager: toneManager,
        );

  static final CallCoordinator instance = CallCoordinator._();

  late final CallCubit cubit;

  Future<void> ensureInitialized({required CallParticipant self}) async {
    await cubit.initialize(selfParticipant: self);
  }

}
