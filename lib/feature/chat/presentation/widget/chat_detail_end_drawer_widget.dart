import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_prefs_keys.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ChatDetailEndDrawerWidget extends StatefulWidget {
  const ChatDetailEndDrawerWidget({
    super.key,
    required this.imageUrl,
    required this.userName,
    required this.isGroup,
    required this.convId,
  });
  final String imageUrl;
  final String userName;
  final bool isGroup;
  final int convId;

  @override
  State<ChatDetailEndDrawerWidget> createState() =>
      _ChatDetailEndDrawerWidgetState();
}

class _ChatDetailEndDrawerWidgetState extends State<ChatDetailEndDrawerWidget> {
  List<dynamic> members = [];
  String? loggedInRole;
  int? loggedInUserId;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loggedInUserId = getCurrentUserId;
    fetchMembers();
  }

  Future<void> fetchMembers() async {
    print("getCurrentUserId: $loggedInUserId");
    try {
      String? accessToken = getString(key: SharedPrefsKeys.accessToken);
      final response = await http.get(
        Uri.parse(
            "${dotenv.get('BASE_URL')}chats/conversation-members?conversation_id=${widget.convId}"),
        headers: {"Authorization": "Bearer $accessToken"},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          members = data["data"];
          // Find logged-in user role from response
          final currentUser = members.firstWhere(
            (m) => m["user_id"] == loggedInUserId,
            orElse: () => {"role": "member"},
          );
          loggedInRole = currentUser["role"];
          isLoading = false;
        });
        print("Logged in userId: $loggedInUserId");
        print("Logged in role: $loggedInRole");
      }
    } catch (e) {
      debugPrint("Error fetching members: $e");
      setState(() => isLoading = false);
    }
  }

  Future<void> leaveGroup() async {
    bool? shouldLeave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Leave Group'),
        content: const Text('Are you sure you want to leave this group?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Leave'),
          ),
        ],
      ),
    );

    if (shouldLeave != true) return;

    try {
      String? accessToken = getString(key: SharedPrefsKeys.accessToken);

      final response = await http.post(
        Uri.parse('${dotenv.get('BASE_URL')}chats/leave'),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'conversation_id': widget.convId,
        }),
      );

      print("LEAVE GROUP RESPONSE: ${response.body}");

      if (response.statusCode == 200) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Left group successfully'),
              backgroundColor: Colors.green,
            ),
          );
          // Close the drawer and navigate back
          Navigator.of(context).pop();
          Navigator.of(context).pop();
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to leave group'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      debugPrint("Error leaving group: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error leaving group'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> removeMember(int userId, String userName) async {
    // Show confirmation dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Remove Member"),
        content: Text("Are you sure you want to remove $userName?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Remove", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      String? accessToken = getString(key: SharedPrefsKeys.accessToken);

      final url = Uri.parse(
        "${dotenv.get('BASE_URL')}chats/remove-member",
      );

      final bodyData = jsonEncode({
        "conversation_id": widget.convId,
        "user_id": userId,
      });

      final response = await http.post(
        url,
        headers: {
          "Authorization": "Bearer $accessToken",
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: bodyData,
      );

      print("REMOVE MEMBER RESPONSE: ${response.body}");

      if (response.statusCode == 200) {
        setState(() {
          members.removeWhere((m) => m["user_id"] == userId);
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("$userName removed successfully"),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Failed to remove member"),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      debugPrint("Remove error: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Error removing member"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // Add Member Dialog
  void showAddMemberDialog() {
    showDialog(
      context: context,
      builder: (context) => AddMemberDialog(
        conversationId: widget.convId,
        existingMemberIds: members.map((m) => m["user_id"] as int).toList(),
        onMembersAdded: () {
          // Refresh member list after adding
          fetchMembers();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      clipBehavior: Clip.none,
      child: ColoredBox(
        color: getColorByTheme(
          context: context,
          colorClass: AppColors.whiteColor,
        ),
        child: Column(
          children: [
            // Profile Header
            Container(
              color: Theme.of(context).primaryColor.withValues(alpha: 0.14),
              constraints: BoxConstraints(
                maxHeight: 0.27.sh,
                maxWidth: double.infinity,
              ),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: (widget.imageUrl.isNotEmpty)
                        ? CachedNetworkImage(
                            imageUrl: widget.imageUrl,
                            height: 0.2.sh,
                            width: 0.2.sh,
                            placeholder: (context, url) {
                              return const Icon(
                                Icons.person,
                                size: 120,
                              );
                            },
                            errorWidget: (context, url, error) {
                              return const Icon(
                                Icons.person,
                                size: 120,
                              );
                            },
                          )
                        : const Icon(
                            Icons.person,
                            size: 120,
                          ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.h),

            // User Name
            TextWidget(
              widget.userName,
              textType: TextTypeConstants.heading,
            ),

            if (widget.isGroup) ...[
              SizedBox(height: 20.h),

              // Members Header with Add Button
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        TextWidget(
                          'Members',
                          textType: TextTypeConstants.subHeading,
                        ),
                        SizedBox(width: 8.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color:
                                Theme.of(context).primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Text(
                            '${members.length}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Add Member Button (only for admins)
                    if (loggedInRole == "admin")
                      IconButton(
                        icon: Icon(
                          Icons.person_add,
                          color: Theme.of(context).primaryColor,
                          size: 24.sp,
                        ),
                        onPressed: showAddMemberDialog,
                        tooltip: "Add member",
                      ),
                  ],
                ),
              ),

              SizedBox(height: 10.h),
              const Divider(height: 1),

              // Members List
              Expanded(
                child: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : buildMemberList(members),
              ),

              // Leave Group Button
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: Colors.grey.shade300,
                      width: 1,
                    ),
                  ),
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: leaveGroup,
                    icon: const Icon(Icons.exit_to_app, color: Colors.red),
                    label: const Text(
                      'Leave Group',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade50,
                      elevation: 0,
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        side: BorderSide(color: Colors.red.shade200),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget buildMemberList(List<dynamic> list) {
    print("loggedInRole: $loggedInRole");
    if (list.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.people_outline,
              size: 64.sp,
              color: Colors.grey,
            ),
            SizedBox(height: 16.h),
            Text(
              "No members found",
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      itemCount: list.length,
      separatorBuilder: (context, index) => Divider(
        height: 1,
        indent: 72.w,
      ),
      itemBuilder: (context, index) {
        final member = list[index];
        final userId = member["user_id"];
        final role = member["role"] ?? "member";
        final isCurrentUser = userId == loggedInUserId;
        final isAdmin = role == "admin";
        final name = member["name"] ?? "User $userId";

        // Generate user initials
        String userInitial = name.isNotEmpty ? name[0].toUpperCase() : "?";

        return ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
          leading: CircleAvatar(
            radius: 24.r,
            backgroundColor: isAdmin
                ? Colors.amber.withOpacity(0.2)
                : Theme.of(context).primaryColor.withOpacity(0.1),
            child: Text(
              userInitial,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: isAdmin ? Colors.amber.shade700 : null,
              ),
            ),
          ),
          title: Row(
            children: [
              Flexible(
                child: Text(
                  "$name",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 15.sp,
                  ),
                ),
              ),
              if (isCurrentUser) ...[
                SizedBox(width: 8.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    "You",
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
          subtitle: Row(
            children: [
              Icon(
                isAdmin ? Icons.admin_panel_settings : Icons.person,
                size: 14.sp,
                color: isAdmin ? Colors.amber.shade700 : Colors.grey,
              ),
              SizedBox(width: 4.w),
              Text(
                role.toUpperCase(),
                style: TextStyle(
                  fontSize: 12.sp,
                  color: isAdmin ? Colors.amber.shade700 : Colors.grey,
                  fontWeight: isAdmin ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ),
          trailing: (loggedInRole == "admin" && !isAdmin && !isCurrentUser)
              ? IconButton(
                  icon: Icon(
                    Icons.remove_circle_outline,
                    color: Colors.red,
                    size: 24.sp,
                  ),
                  onPressed: () => removeMember(userId, name),
                  tooltip: "Remove member",
                )
              : null,
        );
      },
    );
  }
}

// Add Member Dialog Widget
class AddMemberDialog extends StatefulWidget {
  final int conversationId;
  final List<int> existingMemberIds;
  final VoidCallback onMembersAdded;

  const AddMemberDialog({
    super.key,
    required this.conversationId,
    required this.existingMemberIds,
    required this.onMembersAdded,
  });

  @override
  State<AddMemberDialog> createState() => _AddMemberDialogState();
}

class _AddMemberDialogState extends State<AddMemberDialog> {
  TextEditingController searchCtrl = TextEditingController();
  List<dynamic> availableUsers = [];
  List<int> selectedUserIds = [];
  bool isLoading = false;
  bool isAdding = false;

  @override
  void initState() {
    super.initState();
    fetchAvailableUsers();
  }

  @override
  void dispose() {
    searchCtrl.dispose();
    super.dispose();
  }

  Future<void> fetchAvailableUsers({String query = ''}) async {
    setState(() => isLoading = true);

    try {
      String? accessToken = getString(key: SharedPrefsKeys.accessToken);
      final response = await http.get(
        Uri.parse(
            "${dotenv.get('BASE_URL')}chats/search-members?search=$query"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $accessToken",
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // Filter out existing members
        final allUsers = data["data"] ?? [];
        final filteredUsers = allUsers
            .where((user) => !widget.existingMemberIds.contains(user["id"]))
            .toList();

        setState(() {
          availableUsers = filteredUsers;
        });
      }
    } catch (e) {
      debugPrint("Error fetching users: $e");
    }

    setState(() => isLoading = false);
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

  Future<void> addMembers() async {
    if (selectedUserIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Select at least one member")),
      );
      return;
    }

    setState(() => isAdding = true);

    try {
      String? accessToken = getString(key: SharedPrefsKeys.accessToken);

      final response = await http.post(
        Uri.parse('${dotenv.get('BASE_URL')}chats/add-member'),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'conversation_id': widget.conversationId,
          'user_id': selectedUserIds,
        }),
      );

      print("ADD MEMBER RESPONSE: ${response.body}");

      if (response.statusCode == 200) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Members added successfully"),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pop(context);
          widget.onMembersAdded(); // Refresh the member list
        }
      } else {
        throw Exception("Failed to add members");
      }
    } catch (e) {
      debugPrint("Error adding members: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Failed to add members: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      setState(() => isAdding = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: 0.7.sh,
          maxWidth: 0.9.sw,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Add Members",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            // Search Bar
            Padding(
              padding: EdgeInsets.all(16.w),
              child: TextField(
                controller: searchCtrl,
                onChanged: (query) => fetchAvailableUsers(query: query.trim()),
                decoration: InputDecoration(
                  hintText: "Search members...",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                ),
              ),
            ),

            // User List
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : availableUsers.isEmpty
                      ? Center(
                          child: Text(
                            "No users available to add",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.grey,
                            ),
                          ),
                        )
                      : ListView.separated(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          itemCount: availableUsers.length,
                          separatorBuilder: (_, __) => const Divider(height: 1),
                          itemBuilder: (_, index) {
                            final user = availableUsers[index];
                            final id = user["id"];
                            final name = user["name"] ?? "Unknown";
                            final mobileNo = user["mobile_no"] ?? "";
                            final isSelected = selectedUserIds.contains(id);

                            return ListTile(
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 8.h),
                              leading: CircleAvatar(
                                backgroundColor: Theme.of(context)
                                    .primaryColor
                                    .withOpacity(0.1),
                                child: Text(
                                  name.isNotEmpty ? name[0].toUpperCase() : "?",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.sp,
                                  ),
                                ),
                              ),
                              title: Text(
                                name,
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15.sp,
                                ),
                              ),
                              subtitle: mobileNo.isNotEmpty
                                  ? Text(
                                      mobileNo,
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        color: Colors.grey,
                                      ),
                                    )
                                  : null,
                              trailing: Checkbox(
                                value: isSelected,
                                onChanged: (_) => toggleSelect(id),
                              ),
                              onTap: () => toggleSelect(id),
                            );
                          },
                        ),
            ),

            // Add Button
            Container(
              padding: EdgeInsets.all(16.w),
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isAdding ? null : addMembers,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: isAdding
                    ? SizedBox(
                        height: 20.h,
                        width: 20.w,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        "Add Members (${selectedUserIds.length})",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
