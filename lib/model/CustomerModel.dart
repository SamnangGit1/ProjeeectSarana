class Customer {
  final int UserID;
  final String Username;
  final String Email;
  final String Phone;
  final String Address;
  final String AddressType;
  final String HouseNo;
  Customer({
    required this.UserID,
    required this.Username,
    required this.Email,
    required this.Phone,
    required this.Address,
    required this.AddressType,
    required this.HouseNo,
  });
  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      UserID: json['UserID'],
      Username: json['Username'],
      Email: json['Email'],
      Phone: json['Phone'],
      Address: json['Address'],
      AddressType: json['AddressType'],
      HouseNo: json['HouseNo'],
    );
  }
}

