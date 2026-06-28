// 1️⃣ الموديل الرئيسي اللي بيستقبل الـ Response بالكامل
class AllProductsResponseModel {
  String? status;
  int? results;
  ProductsDataModel? data;

  AllProductsResponseModel({this.status, this.results, this.data});

  AllProductsResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    results = json['results'];
    data = json['data'] != null ? ProductsDataModel.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> jsonMap = <String, dynamic>{};
    jsonMap['status'] = status;
    jsonMap['results'] = results;
    if (data != null) {
      jsonMap['data'] = data!.toJson();
    }
    return jsonMap;
  }
}

class ProductsDataModel {
  List<ProductModel>? products;

  ProductsDataModel({this.products});

  ProductsDataModel.fromJson(Map<String, dynamic> json) {
    if (json['products'] != null) {
      products = <ProductModel>[];
      json['products'].forEach((v) {
        products!.add(ProductModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> jsonMap = <String, dynamic>{};
    if (products != null) {
      jsonMap['products'] = products!.map((v) => v.toJson()).toList();
    }
    return jsonMap;
  }
}

class ProductModel {
  String? id;
  String? name;
  num? price;
  ProductCategoryModel? category;
  CompanyModel? company;
  String? image;
  String? description;
  PointsModel? points; 
  bool? isActive;
  String? fromLocation;
  String? toLocation;
  List<dynamic>? addPoints;
  List<dynamic>? defaultList; 
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  ProductModel({
    this.id,
    this.name,
    this.price,
    this.category,
    this.company,
    this.image,
    this.description,
    this.points,
    this.isActive,
    this.fromLocation,
    this.toLocation,
    this.addPoints,
    this.defaultList,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  ProductModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    price = json['price'];
    
    category = json['category'] != null ? ProductCategoryModel.fromJson(json['category']) : null;
    company = json['company'] != null ? CompanyModel.fromJson(json['company']) : null;
    
    image = json['image'];
    description = json['description'];
    
    // 💡 حماية ذكية ضد عشوائية السيرفر في الـ points:
    if (json['points'] != null) {
      if (json['points'] is Map<String, dynamic>) {
        // لو السيرفر بعتها خريطة (قوسين {}) زي المنتج الثاني والثالث
        points = PointsModel.fromJson(json['points']);
      } else if (json['points'] is num) {
        // لو السيرفر بعتها رقم عادي (زي المنتج الأول اللي قيمته 0) حولها لموديل بـ صفر تلقائيًا منعًا للكراش
        points = PointsModel(basePoints: json['points'], bonusPoints: 0, totalPoints: json['points']);
      }
    } else {
      points = null;
    }
    
    isActive = json['isActive'];
    fromLocation = json['fromLocation'];
    toLocation = json['toLocation'];
    
    addPoints = json['addPoints'] != null ? List<dynamic>.from(json['addPoints']) : [];
    defaultList = json['default'] != null ? List<dynamic>.from(json['default']) : [];
    
    createdAt = json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null;
    updatedAt = json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null;
    v = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['price'] = price;
    if (category != null) {
      data['category'] = category!.toJson();
    }
    if (company != null) {
      data['company'] = company!.toJson();
    }
    data['image'] = image;
    data['description'] = description;
    if (points != null) {
      data['points'] = points!.toJson();
    }
    data['isActive'] = isActive;
    data['fromLocation'] = fromLocation;
    data['toLocation'] = toLocation;
    data['addPoints'] = addPoints;
    data['default'] = defaultList;
    if (createdAt != null) {
      data['createdAt'] = createdAt!.toIso8601String();
    }
    if (updatedAt != null) {
      data['updatedAt'] = updatedAt!.toIso8601String();
    }
    data['__v'] = v;
    return data;
  }
}

class ProductCategoryModel {
  String? id;
  String? name;
  String? description;

  ProductCategoryModel({this.id, this.name, this.description});

  ProductCategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['description'] = description;
    return data;
  }
}

class CompanyModel {
  String? id;
  String? name;
  String? logo;

  CompanyModel({this.id, this.name, this.logo});

  CompanyModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    logo = json['logo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['logo'] = logo;
    return data;
  }
}

class PointsModel {
  num? basePoints;
  num? bonusPoints;
  num? totalPoints;

  PointsModel({this.basePoints, this.bonusPoints, this.totalPoints});

  PointsModel.fromJson(Map<String, dynamic> json) {
    basePoints = json['basePoints'];
    bonusPoints = json['bonusPoints'];
    totalPoints = json['totalPoints'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['basePoints'] = basePoints;
    data['bonusPoints'] = bonusPoints;
    data['totalPoints'] = totalPoints;
    return data;
  }
}