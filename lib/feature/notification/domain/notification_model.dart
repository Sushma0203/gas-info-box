class NotificationModel {
  String? title;
  String? titleNe;
  int? id;
  String? description;
  String? time;
  bool? isUnread;
  String? type; // Notification type (All, SMS, Push)
  String? notifyUrl; // Notification URL
  String? createdAt;
  bool? isSeen;

  NotificationModel({
    this.title,
    this.description,
    this.time,
    this.isUnread,
    this.type,
    this.notifyUrl,
    this.createdAt,
    this.id,
    this.titleNe,
    this.isSeen,
  });

  NotificationModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title_en'];
    titleNe = json['title_np'];
    createdAt = json['created_at'];
    description = json['description'];
    isUnread = json['notification_read_by'] == null;
    type = json['type'];
    notifyUrl = json['notify_url'];
    isSeen = json['is_seen'];
  }

  NotificationModel copyWith({
    String? title,
    String? titleNe,
    int? id,
    String? description,
    String? time,
    bool? isUnread,
    String? type,
    String? notifyUrl,
    String? createdAt,
    bool? isSeen,
  }) {
    return NotificationModel(
      title: title ?? this.title,
      titleNe: titleNe ?? this.titleNe,
      id: id ?? this.id,
      description: description ?? this.description,
      time: time ?? this.time,
      isUnread: isUnread ?? this.isUnread,
      type: type ?? this.type,
      notifyUrl: notifyUrl ?? this.notifyUrl,
      createdAt: createdAt ?? this.createdAt,
      isSeen: isSeen ?? this.isSeen,
    );
  }
}
