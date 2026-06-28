class UserModel {
  String? id;
  String? company;
  String? name;
  String? email;
  String? photo;
  String? role;
  int? totalPoints;
  int? pendingPoints;
  int? availablePoints;
  bool? isActive;
  List<dynamic>? bookings;
  List<dynamic>? allBookings;
  String? createdAt;
  String? updatedAt;
  String? passwordChangedAt;
  int? v;
  String? refreshToken;
  String? refreshTokenExpires;

  UserModel({
    this.id,
    this.company,
    this.name,
    this.email,
    this.photo,
    this.role,
    this.totalPoints,
    this.pendingPoints,
    this.availablePoints,
    this.isActive,
    this.bookings,
    this.allBookings,
    this.createdAt,
    this.updatedAt,
    this.passwordChangedAt,
    this.v,
    this.refreshToken,
    this.refreshTokenExpires,
  });

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    company = json['company'];
    name = json['name'];
    email = json['email'];
    photo = json['photo'];
    role = json['role'];
    totalPoints = json['totalPoints'];
    pendingPoints = json['pendingPoints'];
    availablePoints = json['availablePoints'];
    isActive = json['is_active'];
    bookings = json['bookings'] != null
        ? List<dynamic>.from(json['bookings'])
        : [];
    allBookings = json['allBookings'] != null
        ? List<dynamic>.from(json['allBookings'])
        : [];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    passwordChangedAt = json['passwordChangedAt'];
    v = json['__v'];
    refreshToken = json['refreshToken'];
    refreshTokenExpires = json['refreshTokenExpires'];
  }

  Map<String, dynamic> toJson() => {
    "_id": id,
    "company": company,
    "name": name,
    "email": email,
    "photo": photo,
    "role": role,
    "totalPoints": totalPoints,
    "pendingPoints": pendingPoints,
    "availablePoints": availablePoints,
    "is_active": isActive,
    "bookings": bookings,
    "allBookings": allBookings,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
    "passwordChangedAt": passwordChangedAt,
    "__v": v,
    "refreshToken": refreshToken,
    "refreshTokenExpires": refreshTokenExpires,
  };


}
