import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/feature/bdms/presentation/screen/scan_detail_screen.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/bdms/domain/scan_model.dart';
import 'package:gas_flutter/feature/bdms/presentation/cubit/scan_list_cubit.dart';

class ScanListScreen extends StatefulWidget {
  const ScanListScreen({super.key});

  @override
  State<ScanListScreen> createState() => _ScanListScreenState();
}

class _ScanListScreenState extends State<ScanListScreen> {
  @override
  void initState() {
    super.initState();
    _fetch();
  }

  void _fetch({bool refresh = true}) {
    context.read<ScanListCubit>().fetchScanList(
          isToRefresh: refresh,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppbarWidget(title: "BDMS Scans"),
      body: BlocBuilder<ScanListCubit,
          AbsPaginationState<List<ScanModel>>>(
        builder: (context, state) {
          if (state.data?.isEmpty ?? true) {
            return const Center(child: CircularProgressIndicator());
          }

          final list = state.data ?? [];

          if (list.isEmpty) {
            return const Center(child: Text("No scan data found"));
          }

          return RefreshIndicator(
            onRefresh: () async => _fetch(refresh: true),
            child: ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: list.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final scan = list[index];

                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    title: Text(
                      scan.fileNumber,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text("नाम: ${scan.nameNp}"),
                        Text("Citizenship: ${scan.citizenshipNumber}"),
                        Text("Scan Date: ${scan.scannedDateBs}"),
                      ],
                    ),
                    trailing:
                        const Icon(Icons.picture_as_pdf, color: Colors.red),
                   onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => ScanDetailScreen(
        arg: ScanDetailScreenArg(
          id: scan.id.toString(),
          name: scan.nameNp.isNotEmpty
              ? scan.nameNp
              : scan.fileNumber,
        ),
      ),
    ),
  );
},

                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
