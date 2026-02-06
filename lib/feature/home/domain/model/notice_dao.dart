class NoticeDao {
  int? id;
  String? notice;
  String? noticeNe;
  int? wardNo;
  int? branchId;
  String? description;
  String? imagePath;
  String? createdAt;

  NoticeDao({
    this.id,
    this.notice,
    this.noticeNe,
    this.wardNo,
    this.branchId,
    this.description,
    this.imagePath,
    this.createdAt,
  });

  NoticeDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    notice = json['notice'];
    noticeNe = json['notice_ne'];
    wardNo = json['ward_no'];
    branchId = json['branch_id'];
    description = json['description'];
    imagePath = json['image_path'];
    createdAt = json['created_at'];
  }
}
