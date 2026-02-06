import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/home/presentation/screen/static_chat_screen.dart';

class RecentChatsScreen extends StatelessWidget {
  final List<Map<String, String>> recentChats = [
    {
      "name": "नगर प्रमुख",
      "lastMessage": "Hello, k cha halkhabar?",
      "messageCount": "10"
    },
    {"name": "उप-प्रमुख", "lastMessage": "Namaskar Sir!", "messageCount": "2"},
    {
      "name": "प्रमुख प्रशासकीय अधिकृत",
      "lastMessage": "Kata hununcha",
      "messageCount": "3"
    },
    {
      "name": "हरि बहादुर (जनता)",
      "lastMessage":
          "धन्यवाद मेयरज्यू! समस्या छिटो समाधान गरिदिएकोमा हामी सबै आभारी छौं।",
      "messageCount": "2"
    },
  ];

  final List<Map<String, dynamic>> groupChats = [
    {"name": "प्रशासन", "messageCount": 8},
    {"name": "स्वास्थ्य", "messageCount": 2},
    {"name": "राजस्व", "messageCount": 15},
    {"name": "शिक्षा", "messageCount": 15},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: "Chat",
        elevation: 0,
        showBackButton: false,
      ),
      body: ScreenPadding(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget(
              "समूह",
              textType: TextTypeConstants.heading,
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: groupChats.map((group) {
                  return _buildChatCard(
                    name: group['name'],
                    messageCount: group['messageCount'],
                    icon: Icons.group,
                    context: context,
                  );
                }).toList(),
              ),
            ),
            10.verticalSpace,
            TextWidget(
              "हालका च्याटहरू",
              textType: TextTypeConstants.heading,
            ),
            10.verticalSpace,
            ListView.builder(
              shrinkWrap: true,
              itemCount: recentChats.length,
              itemBuilder: (context, index) {
                final chat = recentChats[index];
                return GestureDetector(
                  onTap: () {
                    // Navigate to the Chat Screen
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatScreen(chat["name"]!),
                      ),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: 16),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(12), // Rounded corners
                      border: Border.all(
                        color: Colors.grey.shade300, // Subtle border color
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2), // Soft shadow
                          offset: Offset(0, 4),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: AppColors.primaryColor.lightModeColor
                              .withOpacity(0.2),
                          child: Text(
                            chat["name"]!.substring(0, 1).toUpperCase(),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                chat["name"]!,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                chat["lastMessage"]!,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        int.tryParse(chat['messageCount']!)! > 0
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: Container(
                                  clipBehavior: Clip.antiAlias,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.redAccent,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    '${chat['messageCount']}',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              )
                            : SizedBox()
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildChatCard({
  required String name,
  required int messageCount,
  required IconData icon,
  required BuildContext context,
}) {
  return Card(
    // margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    child: InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatScreen(name),
          ),
        );
      },
      child: Container(
        width: 70.w,
        padding: EdgeInsets.all(7),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.blueAccent.withOpacity(0.2),
              child: Icon(icon, color: Colors.blueAccent),
            ),
            SizedBox(height: 8),
            Text(
              name,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    ),
  );
}
