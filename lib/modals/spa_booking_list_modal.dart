class SpaBookingListModal {
  int? id;
  String? title;
  String? subtitle;
  String? description;
  String? city;
  String? state;
  String? location;
  String? duration;
  String? image;
  String? price;
  String? fromDate;
  String? toDate;
  String? fTime;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? multiTime;

  SpaBookingListModal(
      {this.id,
        this.title,
        this.subtitle,
        this.description,
        this.city,
        this.state,
        this.location,
        this.duration,
        this.image,
        this.price,
        this.fromDate,
        this.toDate,
        this.fTime,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.multiTime});

  SpaBookingListModal.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    subtitle = json['subtitle'];
    description = json['description'];
    city = json['city'];
    state = json['state'];
    location = json['location'];
    duration = json['duration'];
    image = json['image'];
    price = json['price'];
    fromDate = json['from_date'];
    toDate = json['to_date'];
    fTime = json['f_time'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    multiTime = json['multi_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['subtitle'] = this.subtitle;
    data['description'] = this.description;
    data['city'] = this.city;
    data['state'] = this.state;
    data['location'] = this.location;
    data['duration'] = this.duration;
    data['image'] = this.image;
    data['price'] = this.price;
    data['from_date'] = this.fromDate;
    data['to_date'] = this.toDate;
    data['f_time'] = this.fTime;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['multi_time'] = this.multiTime;
    return data;
  }
}
