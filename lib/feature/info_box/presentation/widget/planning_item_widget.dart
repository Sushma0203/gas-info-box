import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/planning_list_dao.dart';

class PlanningItemWidget extends StatelessWidget {
  final PlanningListDao dao;
  const PlanningItemWidget({super.key, required this.dao});

  Color _getBudgetColor() {
    // Example logic: Customize this based on your requirement
    if (dao.budget != null && int.tryParse(dao.budget!)! > 1000000) {
      return Colors.green;
    } else if (dao.budget != null && int.tryParse(dao.budget!)! > 500000) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    final budgetColor = _getBudgetColor();

    return Container(
      decoration: BoxDecoration(
        color: budgetColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title Row
                Row(
                  children: [
                    Expanded(
                      child: TextWidget(
                        'Ward No: ${dao.wardNo ?? "N/A"}',
                        textType: TextTypeConstants.title,
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 18,
                      color: Colors.grey,
                    ),
                  ],
                ),

                10.verticalSpace,

                // Address
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16, color: Colors.grey),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextWidget(
                        dao.yojanaAddress ?? "N/A",
                        textType: TextTypeConstants.description,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Budget
                Row(
                  children: [
                    const Icon(Icons.attach_money,
                        size: 16, color: Colors.grey),
                    const SizedBox(width: 8),
                    Text(
                      'Budget: ${dao.budget?.toString() ?? "N/A"}',
                      style: TextStyle(
                        color: budgetColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Status Tag (Optional Visual)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: budgetColor.withOpacity(0.9),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Text(
                dao.department ?? "Planning",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
