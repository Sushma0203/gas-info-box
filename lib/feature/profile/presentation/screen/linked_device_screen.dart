import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/profile/domain/dao/linked_device_dao.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/linked_device_cubit.dart';

class LinkedDeviceScreen extends StatefulWidget {
  @override
  _LinkedDeviceScreenState createState() => _LinkedDeviceScreenState();
}

class _LinkedDeviceScreenState extends State<LinkedDeviceScreen> {
  @override
  void initState() {
    context.read<LinkedDeviceCubit>().linkedDevice();
    super.initState();
  }

  void _removeDevice({required String deviceId}) {
    context.read<LinkedDeviceCubit>().removeDevice(deviceId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Linked Devices'),
        actions: [],
      ),
      body: BlocBuilder<LinkedDeviceCubit,
          AbsNormalState<List<LinkedDevicesDao>>>(
        builder: (context, state) {
          final List<LinkedDevicesDao> linkedDevices =
              state.data ?? <LinkedDevicesDao>[];
          return ScreenPadding(
            child: AbsNormalView(
              absNormalStatus: state.absNormalStatus,
              onTapToRefresh: () {
                context.read<LinkedDeviceCubit>().linkedDevice();
              },
              child: ListView.separated(
                itemCount: linkedDevices.length,
                separatorBuilder: (context, index) => 10.verticalSpace,
                itemBuilder: (context, index) {
                  final LinkedDevicesDao device =
                      state.data?[index] ?? LinkedDevicesDao();
                  return ShadowBorderContainer(
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue.shade100,
                        child: Icon(
                          Icons.devices,
                          color: AppColors.primaryColor.lightModeColor,
                        ),
                      ),
                      title: TextWidget(
                        device.deviceName ?? '',
                        textType: TextTypeConstants.title,
                      ),
                      subtitle: TextWidget(
                        device.os ?? '--',
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _removeDevice(
                          deviceId: device.deviceId ?? '',
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
