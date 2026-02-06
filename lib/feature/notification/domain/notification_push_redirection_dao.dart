class NotificationPushRedirectionDao {
  String? title;
  String? message;
  String? type;
  String? id;
  String? sentAt;
  String? redirectionUrl;
  String? date;
  String? readAt;
  String? timeStamp;
  String? actionType;
  String? actionValue;

  NotificationPushRedirectionDao({
    this.title,
    this.message,
    this.type,
    this.id,
    this.sentAt,
    this.redirectionUrl,
    this.date,
    this.readAt,
    this.timeStamp,
    this.actionType,
    this.actionValue,
  });

  NotificationPushRedirectionDao.fromJson(Map<String, dynamic> map) {
    title = map['title'];
    message = map['message'];
    redirectionUrl = map['redirection_url'];
    sentAt = map['sent_at'];
    type = map['type'];
    id = map['id']?.toString();
    date = map['date'];
    readAt = map['read_at'];
    timeStamp = map['time_stamp'];
    actionType = map['action_type'];
    actionValue = map['action_value'];
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'message': message,
      'redirection_url': redirectionUrl,
      'sent_at': sentAt,
      'type': type,
      'id': id,
      'date': date,
      'read_at': readAt,
      'time_stamp': timeStamp,
      'action_type': actionType,
      'action_value': actionValue,
    };
  }
}
