class BookingModel {
  int? userId;
  int? spaclubId;
  String? name;
  String? phone;
  String? bookingDate;
  String? bookingTime;
  int? price;
  String? message;
  String? paymentStatus;
  String? updatedAt;
  String? createdAt;
  int? id;

  BookingModel(
      {this.userId,
      this.spaclubId,
      this.name,
      this.phone,
      this.bookingDate,
      this.bookingTime,
      this.price,
      this.message,
      this.paymentStatus,
      this.updatedAt,
      this.createdAt,
      this.id});

  BookingModel.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    spaclubId = json['spaclub_id'];
    name = json['name'];
    phone = json['phone'];
    bookingDate = json['booking_date'];
    bookingTime = json['booking_time'];
    price = json['price'];
    message = json['message'];
    paymentStatus = json['payment_status'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['spaclub_id'] = this.spaclubId;
    data['name'] = this.name;
    data['phone'] = this.phone;
    data['booking_date'] = this.bookingDate;
    data['booking_time'] = this.bookingTime;
    data['price'] = this.price;
    data['message'] = this.message;
    data['payment_status'] = this.paymentStatus;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['id'] = this.id;
    return data;
  }
}
