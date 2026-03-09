class ItemsModal {
  int? id;
  String? icon;
  String? duration;
  String? title;
  String? subtitle;
  String? description;
  String? image;
  String? createdAt;
  String? updatedAt;
  int? status;
  int? price;
  int count = 0;

  ItemsModal(
      {this.id,
        this.icon,
        this.duration,
        this.title,
        this.subtitle,
        this.description,
        this.image,
        this.createdAt,
        this.updatedAt,
        this.status,
        this.price,
         this.count = 0,});

  ItemsModal.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    icon = json['icon'];
    duration = json['duration'];
    title = json['title'];
    subtitle = json['subtitle'];
    description = json['description'];
    image = json['image'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    status = json['status'];
    price = json['price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['icon'] = this.icon;
    data['duration'] = this.duration;
    data['title'] = this.title;
    data['subtitle'] = this.subtitle;
    data['description'] = this.description;
    data['image'] = this.image;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['status'] = this.status;
    data['price'] = this.price;
    return data;
  }
}
