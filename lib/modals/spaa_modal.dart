class SpaaModal {
  int? id;
  String? title;
  String? subtitle;
  String? description;
  int? categoryId;
  String? category;
  String? image;
  String? price;
  String? city;
  String? state;
  String? location;

  String? fromDate;
  String? toDate;
  List<String>? multiTime;

  SpaaModal(
      {this.id,
        this.title,
        this.subtitle,
        this.description,
        this.categoryId,
        this.category,
        this.image,
        this.price,
        this.city,
        this.state,
        this.location,
        this.fromDate,
        this.toDate,
        this.multiTime});

  SpaaModal.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    subtitle = json['subtitle'];
    description = json['description'];
    categoryId = json['category_id'];
    category = json['category'] ?? json['category_name'];
    image = json['image'];
    price = json['price'];
    city = json['city'];
    state = json['state'];
    location = json['location'];
    fromDate = json['from_date'];
    toDate = json['to_date'];
    multiTime = json['multi_time'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['subtitle'] = this.subtitle;
    data['description'] = this.description;
    data['category_id'] = this.categoryId;
    data['category'] = this.category;
    data['image'] = this.image;
    data['price'] = this.price;
    data['city'] = this.city;
    data['state'] = this.state;
    data['location'] = this.location;
    data['from_date'] = this.fromDate;
    data['to_date'] = this.toDate;
    data['multi_time'] = this.multiTime;
    return data;
  }
}
