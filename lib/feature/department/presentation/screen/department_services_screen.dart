import 'package:flutter/material.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/department/presentation/cubit/deparment_services_list_cubit.dart';
import 'package:gas_flutter/feature/department/presentation/widget/deparment_services_list_widget.dart';

class DepartmentServicesScreenArg {
  String? name;
  String? deparmentId;
  int? id;

  bool isForWadaPatra;

  bool isForWard;

  DepartmentServicesScreenArg({
    this.name,
    this.deparmentId,
    this.isForWadaPatra = false,
    this.id,
    this.isForWard = false,
  });

  Map<String, dynamic> toJson() {
    return {
      if (isForWard) ...{
        'ward_no': deparmentId,
        "entity_name": 'ward',
      } else ...{
        "department_id": deparmentId,
        "entity_name": 'department',
      },
      if (isForWadaPatra) "id": id,
    };
  }
}

class DepartmentServicesScreen extends StatefulWidget {
  final DepartmentServicesScreenArg arg;
  const DepartmentServicesScreen({super.key, required this.arg});

  @override
  State<DepartmentServicesScreen> createState() =>
      _DepartmentServicesScreenState();
}

class _DepartmentServicesScreenState extends State<DepartmentServicesScreen> {
  @override
  void initState() {
    getIt<DeparmentServicesListCubit>().fetchServices(
      arg: widget.arg,
      isToRefresh: true,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: widget.arg.name,
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: DeparmentServicesListWidget(),
          ),
        ],
      ),
    );
  }
}

class MunicipalityHeader extends StatelessWidget {
  final Map<String, dynamic> municipalityData;

  const MunicipalityHeader({Key? key, required this.municipalityData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Extract data
    final String nameEn = municipalityData['name'] ?? '';
    final String nameNe = municipalityData['name_ne'] ?? '';
    final String address = municipalityData['address'] ?? '';
    final String addressNe = municipalityData['address_ne'] ?? '';
    final String phone = municipalityData['phone'] ?? '';
    final String website = municipalityData['website'] ?? '';
    final Map<String, dynamic> sloganMap = municipalityData['slogan'] ?? {};
    final String sloganEn = sloganMap['en'] ?? '';
    final String sloganNe = sloganMap['np'] ?? '';

    // (Optional) logos if they exist
    final String? leftLogo = municipalityData['left_logo'];
    final String? rightLogo = municipalityData['right_logo'];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFDA000D), Color(0xFFE54D56)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: optional logos + English/Nepali name
          Row(
            children: [
              if (leftLogo != null)
                Image.network(
                  leftLogo,
                  height: 40,
                  width: 40,
                  fit: BoxFit.cover,
                ),
              if (leftLogo != null) const SizedBox(width: 8),

              // Municipality names
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nameEn,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    if (nameNe.isNotEmpty)
                      Text(
                        nameNe,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                  ],
                ),
              ),

              if (rightLogo != null) const SizedBox(width: 8),
              if (rightLogo != null)
                Image.network(
                  rightLogo,
                  height: 40,
                  width: 40,
                  fit: BoxFit.cover,
                ),
            ],
          ),

          const SizedBox(height: 16),

          // Slogan (English + Nepali)
          if (sloganEn.isNotEmpty || sloganNe.isNotEmpty)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (sloganEn.isNotEmpty)
                  Text(
                    sloganEn,
                    style: const TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      color: Colors.white,
                    ),
                  ),
                if (sloganNe.isNotEmpty)
                  Text(
                    sloganNe,
                    style: const TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      color: Colors.white70,
                    ),
                  ),
                const SizedBox(height: 8),
              ],
            ),

          // Address (English + Nepali)
          if (address.isNotEmpty || addressNe.isNotEmpty)
            Row(
              children: [
                const Icon(Icons.location_on, color: Colors.white, size: 16),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    address.isNotEmpty ? address : addressNe,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),

          // Phone
          if (phone.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.phone, color: Colors.white, size: 16),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    phone,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],

          // Website
          if (website.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.web, color: Colors.white, size: 16),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    website,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
