class CategoryModal {
  String? category;
  String? image;

  CategoryModal({this.category, this.image});

  CategoryModal.fromJson(Map<String, dynamic> json) {
    category = json['category'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['category'] = this.category;
    data['image'] = this.image;
    return data;
  }
}
