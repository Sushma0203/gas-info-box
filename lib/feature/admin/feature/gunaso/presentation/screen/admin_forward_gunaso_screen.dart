import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/dropdown_field_widget.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/app_template/utils/form_validator.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/default_list_shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/domain/dao/gunaso_forward_member_dao.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/cubit/gunaso_forward_submission_cubit.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/cubit/gunaso_management_user_list_cubit.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/gunaso/domain/dto/gunaso_forward_submission_dto.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_detail_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/employee_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/employee_list_cubit.dart';

class AdminForwardGunasoScreenArg {
  final int? gunasoId;
  AdminForwardGunasoScreenArg({this.gunasoId});
}

class AdminForwardGunasoScreen extends StatefulWidget {
  final AdminForwardGunasoScreenArg arg;
  const AdminForwardGunasoScreen({super.key, required this.arg});

  @override
  State<AdminForwardGunasoScreen> createState() =>
      _AdminForwardGunasoScreenState();
}

class _AdminForwardGunasoScreenState extends State<AdminForwardGunasoScreen> {
  List<String> list = [
    'Forward',
    'Completed',
  ];

  final ValueNotifier<String?> _selectedStatus = ValueNotifier(null);

  final ValueNotifier<GunasoUserDao?> _selectedMember =
      ValueNotifier<GunasoUserDao?>(null);
  final TextEditingController _remarkController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    context.read<GunasoManagementUserListCubit>().fetchEmployee(
          isToRefresh: true,
        );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'Forward Gunaso',
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            ValueListenableBuilder<String?>(
              valueListenable: _selectedStatus,
              builder: (context, value, _) {
                return DropdownFieldWidget<String>(
                  labelText: 'Status',
                  mode: Mode.MENU,
                  validatorFunc: (p0) =>
                      FormValidator.fieldRequireValidator(p0),
                  maxHeight: 200.h,
                  itemAsString: (p0) => p0 ?? '',
                  onChanged: (val) {
                    _selectedStatus.value = val;

                    if (_selectedStatus.value?.toLowerCase() == 'forward') {
                      context.read<EmployeeListCubit>().fetchEmployee(
                            isToRefresh: true,
                          );
                    }
                  },
                  items: list,
                );
              },
            ),
            15.verticalSpace,
            ValueListenableBuilder(
                valueListenable: _selectedStatus,
                builder: (context, status, _) {
                  return ValueListenableBuilder(
                    valueListenable: _selectedMember,
                    builder: (context, selectedMember, _) {
                      return BlocBuilder<GunasoManagementUserListCubit,
                          AbsPaginationState<List<GunasoUserDao>>>(
                        builder: (context, state) {
                          return AbsNormalView(
                            absNormalStatus: state.absNormalStatus,
                            isToEnablePullToRefresh: false,
                            loadingWidget: DefaultListShimmerWidget(
                              itemCount: 1,
                            ),
                            onTapToRefresh: () {},
                            child: DropdownFieldWidget<GunasoUserDao?>(
                              labelText: 'Forward Member',
                              selectedItem: selectedMember,
                              enabled: false,
                              onChanged: (val) {
                                _selectedMember.value = val;
                              },
                              items: state.data ?? [],
                              itemAsString: (val) => val?.name ?? '',
                            ).padBottom(bottom: 15.h).onTap(
                              () {
                                getIt<NavigationService>()
                                    .pushNamed(
                                  RouteName.adminForwardableMembersListScreen,
                                )
                                    .then((value) {
                                  _selectedMember.value =
                                      value as GunasoUserDao?;
                                });
                              },
                            ),
                          );
                        },
                      ).visible(
                        status?.toLowerCase() == 'forward',
                      );
                    },
                  );
                }),
            TextFieldWidget(
              labelText: 'Remarks',
              hintText: 'Enter your remarks',
              controller: _remarkController,
              maxLines: 4,
              validator: FormValidator.fieldRequireValidator,
            ),
            Spacer(),
            BlocConsumer<GunasoForwardSubmissionCubit, AbsNormalState>(
              listener: (context, state) {
                if (state.absNormalStatus == AbsNormalStatus.success) {
                  getIt<NavigationService>().pop();
                  getIt<NavigationService>().pop();
                  getIt<GunasoDetailCubit>().fetchDetails(
                    id: widget.arg.gunasoId.toString(),
                  );
                } else if (state.absNormalStatus == AbsNormalStatus.error) {
                  showErrorToast(
                    message: state.failure?.message ?? 'Something went wrong',
                  );
                }
              },
              builder: (context, state) {
                return ButtonWidget(
                  absStatus: state.absNormalStatus,
                  title: 'Submit',
                  onTap: () {
                    if (_formKey.currentState?.validate() ?? false) {
                      context.read<GunasoForwardSubmissionCubit>().submit(
                            dto: GunasoForwardSubmissionDto(
                              gunasoId: widget.arg.gunasoId ?? 0,
                              forwardedMemberId: _selectedMember.value?.id,
                              remarks: _remarkController.text,
                              status: _selectedStatus.value ?? '',
                            ),
                          );
                    }
                  },
                );
              },
            ).padBottom(bottom: 10.h)
          ],
        ).padHorizontal(),
      ),
    );
  }
}
