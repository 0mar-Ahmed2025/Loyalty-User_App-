class BookingResponseModel {
  String? status;
  int? results;
  BookingData? data;

  BookingResponseModel({this.status, this.results, this.data});

  BookingResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    results = json['results'];
    data = json['data'] != null ? BookingData.fromJson(json['data']) : null;
  }
}

class BookingData {
  List<BookingModel>? bookings;

  BookingData({this.bookings});

  BookingData.fromJson(Map<String, dynamic> json) {
    if (json['bookings'] != null) {
      bookings = <BookingModel>[];
      json['bookings'].forEach((v) {
        bookings!.add(BookingModel.fromJson(v));
      });
    }
  }
}

class BookingModel {
  String? id;
  BookingUserModel? user;
  BookingProductModel? product;
  String? companyId;
  String? bookingType;
  int? quantity;
  num? totalPrice;
  BookingCouponModel? coupon;
  num? discountAmount;
  num? usedPoints;
  num? earnedPoints;
  num? finalPrice;
  String? paymentStatus;
  String? bookingStatus;
  DateTime? createdAt;
  DateTime? updatedAt;

  BookingModel({
    this.id,
    this.user,
    this.product,
    this.companyId,
    this.bookingType,
    this.quantity,
    this.totalPrice,
    this.coupon,
    this.discountAmount,
    this.usedPoints,
    this.earnedPoints,
    this.finalPrice,
    this.paymentStatus,
    this.bookingStatus,
    this.createdAt,
    this.updatedAt,
  });

  BookingModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    user = json['user'] != null
        ? BookingUserModel.fromJson(json['user'])
        : null;
    product = json['product'] != null
        ? BookingProductModel.fromJson(json['product'])
        : null;
    companyId = json['company'];
    bookingType = json['bookingType'];
    quantity = json['quantity'];
    totalPrice = json['totalPrice'];
    coupon = json['coupon'] != null
        ? BookingCouponModel.fromJson(json['coupon'])
        : null;
    discountAmount = json['discountAmount'];
    usedPoints = json['usedPoints'];
    earnedPoints = json['earnedPoints'];
    finalPrice = json['finalPrice'];
    paymentStatus = json['paymentStatus'];
    bookingStatus = json['bookingStatus'];
    createdAt = json['createdAt'] != null
        ? DateTime.parse(json['createdAt'])
        : null;
    updatedAt = json['updatedAt'] != null
        ? DateTime.parse(json['updatedAt'])
        : null;
  }
}

class BookingUserModel {
  String? id;
  String? name;
  String? email;

  BookingUserModel({this.id, this.name, this.email});

  BookingUserModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    email = json['email'];
  }
}

class BookingProductModel {
  String? id;
  String? name;
  num? price;
  BookingCategoryModel? category;
  BookingCompanyModel? company;
  String? image;

  BookingProductModel({
    this.id,
    this.name,
    this.price,
    this.category,
    this.company,
    this.image,
  });

  BookingProductModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    price = json['price'];
    category = json['category'] != null
        ? BookingCategoryModel.fromJson(json['category'])
        : null;
    company = json['company'] != null
        ? BookingCompanyModel.fromJson(json['company'])
        : null;
    image = json['image'];
  }
}

class BookingCategoryModel {
  String? id;
  String? name;
  String? description;

  BookingCategoryModel({this.id, this.name, this.description});

  BookingCategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    description = json['description'];
  }
}

class BookingCompanyModel {
  String? id;
  String? name;
  String? logo;

  BookingCompanyModel({this.id, this.name, this.logo});

  BookingCompanyModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    logo = json['logo'];
  }
}

class BookingCouponModel {
  String? id;
  String? code;
  num? discount;

  BookingCouponModel({this.id, this.code, this.discount});

  BookingCouponModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'] ?? json['id'];
    code = json['code'];
    discount = json['discount'];
  }
}
