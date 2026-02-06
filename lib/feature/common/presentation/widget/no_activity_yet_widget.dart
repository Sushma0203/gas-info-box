import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';

class NoActivityHistory extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final double iconSize;
  final Color iconColor;

  const NoActivityHistory({
    Key? key,
    this.title = 'No activity history available',
    this.subtitle,
    this.icon = Icons.history_toggle_off,
    this.iconSize = 60,
    this.iconColor = Colors.grey,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: iconSize, color: iconColor),
            const SizedBox(height: 16),
            TextWidget(
              title,
              textType: TextTypeConstants.title,
              textAlign: TextAlign.center,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
