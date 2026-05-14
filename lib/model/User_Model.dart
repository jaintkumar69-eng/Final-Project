class UserModel {
  String? id;
  String? name;
  String? email;
  String? password;

  UserModel({this.id, this.name, this.email, this.password});

  // FROM JSON
  factory UserModel.fromJson(Map<String, dynamic> json, String documentId) {
    return UserModel(
      id: documentId,
      name: json['name'],
      email: json['email'],
      password: json['password'],
    );
  }

  // TO JSON
  Map<String, dynamic> toJson() {
    return {"name": name, "email": email, "password": password};
  }
}
