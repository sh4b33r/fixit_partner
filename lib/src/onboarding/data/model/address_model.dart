class Address {
  final String houseInfo;
  final String localityInfo;
  final String pinCode;
  final String city;
  final String state;

  Address({
    required this.houseInfo,
    required this.localityInfo,
    required this.pinCode,
    required this.city,
    required this.state,
  });

  
  Map<String, dynamic> toJson() {
    return {
      "houseInfo": houseInfo,
      "localityInfo": localityInfo,
      "pinCode": pinCode,
      "city": city,
      "state": state,
    };
  }

  
  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      houseInfo: json['houseInfo'],
      localityInfo: json['localityInfo'],
      pinCode: json['pinCode'],
      city: json['city'],
      state: json['state'],
    );
  }
}
