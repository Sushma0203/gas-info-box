import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_prefs_keys.dart';
import 'package:gas_flutter/feature/chat/presentation/screen/chat_screen.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_item_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';


class GroupChatAddParticipantsArgModel {
  final bool isFromCreateUserGroup;
  GroupChatAddParticipantsArgModel({this.isFromCreateUserGroup = false});
}

class GroupChatAddParticipantsScreen extends StatefulWidget {
  final GroupChatAddParticipantsArgModel argModel;
  const GroupChatAddParticipantsScreen({super.key, required this.argModel});

  @override
  State<GroupChatAddParticipantsScreen> createState() =>
      _GroupChatAddParticipantsScreenState();
}

class _GroupChatAddParticipantsScreenState
    extends State<GroupChatAddParticipantsScreen> {
  TextEditingController searchCtrl = TextEditingController();
  TextEditingController groupNameCtrl = TextEditingController();

  List<dynamic> users = [];
  List<int> selectedUserIds = [];

  bool isLoading = false;
  Timer? debounce;

  @override
  void initState() {
    super.initState();
    fetchUsers(); // Load initial users
  }

  @override
  void dispose() {
    debounce?.cancel();
    super.dispose();
  }

  /// Fetch users from API with optional search text
  Future<void> fetchUsers({String query = ''}) async {
    setState(() => isLoading = true);
    String apiUrl =
    "${dotenv.get('BASE_URL')}chats/search-members?search=$query";

    try {
      String? accessToken = getString(key: SharedPrefsKeys.accessToken);
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $accessToken",  
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        setState(() {
          users = data["data"] ?? [];
        });
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Exception: $e");
    }

    setState(() => isLoading = false);
  }

  void onSearchChanged(String query) {
    if (debounce?.isActive ?? false) debounce!.cancel();

    debounce = Timer(const Duration(milliseconds: 400), () {
      fetchUsers(query: query.trim());
    });
  }

  void toggleSelect(int id) {
    setState(() {
      if (selectedUserIds.contains(id)) {
        selectedUserIds.remove(id);
      } else {
        selectedUserIds.add(id);
      }
    });
  }

  void goNext() {
    if (selectedUserIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Select at least one participant')),
      );
      return;
    }

    Navigator.pop(context, selectedUserIds);
  }

Future<void> createConversation() async {

  final groupName = groupNameCtrl.text.trim();
  if (groupName.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Group name required")),
    );
    return;
  }

  if (selectedUserIds.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Select at least one participant")),
    );
    return;
  }
  print("selectedUserIds: $selectedUserIds, groupName: $groupName");

  try {
    String? accessToken = getString(key: SharedPrefsKeys.accessToken);
    

    final response = await http.post(
      Uri.parse("${dotenv.get('BASE_URL')}chats/createConversation"),
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $accessToken",
      },
      body: {
        "is_group": "1",
        "name": groupName,
        "receiver_id": jsonEncode(selectedUserIds),
      },
    );
      // print("Response Status: ${response.statusCode}, Body: ${response.body}");
    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      // print("Conversation Created: $data");

      final conversationId = data["conversation_id"];
      final newChat = ChatHomeConversationItemModel(
          id: conversationId,
          name: groupName,
          isGroup: true,
          image: null,
          members: selectedUserIds
              .map((e) => Member(
                    userId: e,
                  ))
              .toList(),
        );


      /// ⬇️ Redirect to chat page
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatMessageScreen(chatModel: newChat),
      ),
    );

    } else {
      print("Error: ${response.body}");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to create conversation")),
      );
    }
  } catch (e) {
    print("Exception dssdsdsdsd: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Something went wrong")),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
          title: 'Create Group Chat',
        ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.w),
            child:  TextFieldWidget(
                   controller: groupNameCtrl,
                    labelText: 'Group Name',
                  // hintText: 'विवरण लेख्नुहोस्',
                 
                ),
            ),
          // 🔍 Search Bar
          Padding(
            padding: EdgeInsets.all(16.w),
            child: TextField(
              controller: searchCtrl,
              onChanged: onSearchChanged,
              decoration: InputDecoration(
                hintText: "Search members...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            ),
          ),

          // 🔄 Loading
          if (isLoading)
            Expanded(
              child: Center(child: CircularProgressIndicator()),
            )

          // 📭 Empty State
          else if (users.isEmpty)
            Expanded(
              child: Center(child: Text("No users found")),
            )

          // 📋 Users List
          else
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.all(16.w),
                itemBuilder: (_, index) {
                  final user = users[index];
                  final id = user["id"];
                  final name = user["name"] ?? "Unknown";
                  final mobileNo = user["mobile_no"] ?? "Unknown";
                  final isSelected = selectedUserIds.contains(id);

                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(name.isNotEmpty ? name[0] : "?"),
                    ),
                    title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextWidget(name ?? ""),
                          TextWidget(mobileNo ?? ""),
                        ],
                      ),
                    trailing: Checkbox(
                      value: isSelected,
                      onChanged: (_) => toggleSelect(id),
                    ),
                    onTap: () => toggleSelect(id),
                  );
                },
                separatorBuilder: (_, __) => SizedBox(height: 12.h),
                itemCount: users.length,
              ),
            ),

          // Continue Button
          Container(
            padding: EdgeInsets.all(16.w),
            width: double.infinity,
            child: ElevatedButton(
              onPressed: createConversation,
              child: Text("Continue (${selectedUserIds.length})"),
            ),
          )
        ],
      ),
    );
  }
}
