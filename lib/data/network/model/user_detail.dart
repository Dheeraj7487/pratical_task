class UserInfo {
  int? id;
  String? name;
  String? email;
  String? exeprience;

  UserInfo({this.id, this.name, this.email, this.exeprience});

  factory UserInfo.fromMap(Map<String, dynamic> json) {
    return UserInfo(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      exeprience: json['exeprience'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'exeprience': exeprience,
    };
  }
}
