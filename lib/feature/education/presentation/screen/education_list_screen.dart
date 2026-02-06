import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/education/domain/education_model.dart';
import 'package:gas_flutter/feature/education/presentation/cubit/education_list_cubit.dart';
import 'package:gas_flutter/feature/education/presentation/widget/education_list_item_widget.dart';

class EducationListScreen extends StatefulWidget {
  const EducationListScreen({super.key});

  @override
  State<EducationListScreen> createState() => _EducationListScreenState();
}

class _EducationListScreenState extends State<EducationListScreen> {
  @override
  void initState() {
    // TODO: implement initState

    getIt<EducationListCubit>().fetchEducationList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Education List'),
      ),
      body: BlocBuilder<EducationListCubit,
          AbsPaginationState<List<EducationModel>>>(
        builder: (context, state) {
          return ListView.builder(
              itemCount: state.data?.length ?? 0,
              itemBuilder: (context, index) {
                List<EducationModel> educationModels =
                    state.data ?? []; // Replace with actual data source
                return EducationListItemWidget(
                  educationModel: educationModels[index],
                );
              });
        },
      ),
    );
  }
}
