class SpaServiceModal {
  final int id;
   String? title;
   String? date;
   String? time;
   bool? isSelected;

  SpaServiceModal({
    required this.id,
     this.title,
     this.date,
     this.time,
     this.isSelected,
  });
}

class ServiceModal {
  final int id;
  String? title;
  bool? isSelected;
  String? price;
  String? offerPrice;

  ServiceModal({
    required this.id,
    this.title,
    this.isSelected,
    this.price,
    this.offerPrice,
  });
}
