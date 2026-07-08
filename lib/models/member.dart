class Member {
  int? id;

  String name;
  String fatherName;
  String phone;
  String address;
  String joinDate;
  int monthlyFee;

  Member({
    this.id,
    required this.name,
    required this.fatherName,
    required this.phone,
    required this.address,
    required this.joinDate,
    required this.monthlyFee,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'fatherName': fatherName,
      'phone': phone,
      'address': address,
      'joinDate': joinDate,
      'monthlyFee': monthlyFee,
    };
  }

  factory Member.fromMap(Map<String, dynamic> map) {
    return Member(
      id: map['id'],
      name: map['name'],
      fatherName: map['fatherName'],
      phone: map['phone'],
      address: map['address'],
      joinDate: map['joinDate'],
      monthlyFee: map['monthlyFee'],
    );
  }
}