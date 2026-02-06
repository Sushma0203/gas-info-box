class SliderModel {
  int? id;
  String? title;
  String? description;
  String? tag;
  String? link;
  int? displayOrder;

  SliderModel({
    this.id,
    this.title,
    this.description,
    this.tag,
    this.link,
    this.displayOrder,
  });

  SliderModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['Title'];
    description = json['description'];
    tag = json['tag'];
    link = json['Image'];
    displayOrder = json['display_order'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['tag'] = this.tag;
    data['link'] = this.link;
    data['display_order'] = this.displayOrder;
    return data;
  }
}
