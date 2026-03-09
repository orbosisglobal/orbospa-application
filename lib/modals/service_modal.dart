class ServiceModal {
  int? id;
  String? title;
  String? image;
  String? price;

  ServiceModal({this.id, this.title, this.image, this.price});

  ServiceModal.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    image = json['image'];
    price = json['price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['image'] = this.image;
    data['price'] = this.price;
    return data;
  }
}
