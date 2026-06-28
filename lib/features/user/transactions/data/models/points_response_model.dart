class PointsResponseModel {
  String? status;
  int? results;
  PointsDataModel? data;

  PointsResponseModel({this.status, this.results, this.data});

  PointsResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    results = json['results'];
    data = json['data'] != null ? PointsDataModel.fromJson(json['data']) : null;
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

class PointsDataModel {
  List<PointHistoryModel>? points;

  PointsDataModel({this.points});

  PointsDataModel.fromJson(Map<String, dynamic> json) {
    if (json['points'] != null) {
      points = <PointHistoryModel>[];
      json['points'].forEach((v) {
        points!.add(PointHistoryModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> jsonMap = <String, dynamic>{};
    if (points != null) {
      jsonMap['points'] = points!.map((v) => v.toJson()).toList();
    }
    return jsonMap;
  }
}

class PointHistoryModel {
  String? id;
  String? userId;
  num? earngPoints;
  num? lostPoints;
  String? due;
  String? companyId;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  PointHistoryModel({
    this.id,
    this.userId,
    this.earngPoints,
    this.lostPoints,
    this.due,
    this.companyId,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  PointHistoryModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    userId = json['userId'];
    earngPoints = json['earngPoints'];
    lostPoints = json['LostPoints'];
    due = json['due'];
    companyId = json['companyId'];
    createdAt = json['createdAt'] != null
        ? DateTime.parse(json['createdAt'])
        : null;
    updatedAt = json['updatedAt'] != null
        ? DateTime.parse(json['updatedAt'])
        : null;
    v = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> jsonMap = <String, dynamic>{};
    jsonMap['_id'] = id;
    jsonMap['userId'] = userId;
    jsonMap['earngPoints'] = earngPoints;
    jsonMap['LostPoints'] = lostPoints;
    jsonMap['due'] = due;
    jsonMap['companyId'] = companyId;
    if (createdAt != null) {
      jsonMap['createdAt'] = createdAt!.toIso8601String();
    }
    if (updatedAt != null) {
      jsonMap['updatedAt'] = updatedAt!.toIso8601String();
    }
    jsonMap['__v'] = v;
    return jsonMap;
  }
}
