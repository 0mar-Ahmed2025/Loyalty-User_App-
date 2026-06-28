class LogoutResponseModel {
  String? status;
  String? message;

  LogoutResponseModel({this.status, this.message});

  LogoutResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
  }
}
