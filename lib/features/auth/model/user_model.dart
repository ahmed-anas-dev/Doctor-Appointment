 class UserModel {
  String token;
  String username;
  UserModel({required this.token,required this.username});
  factory UserModel.fromJson(Map<String,dynamic> json){
    return UserModel(token: json["token"]??"", username: json["Username"]??"");
  }
  Map toJson(){
    return {
      "token":token,
      "username":username,
    };
  }
 }