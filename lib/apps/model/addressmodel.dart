class AddressModel {
  final int id;
  final String firstName;
  final String address1;
  final String address2;
  final String city;
  final String state;
  final String country;
  final String countryCode;
  final String zip;
  final String phone;

  AddressModel({
    required this.id,
    required this.firstName,
    required this.address1,
    required this.address2,
    required this.city,
    required this.state,
    required this.country,
    required this.countryCode,
    required this.zip,
    required this.phone,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id'] ?? 0,
      firstName: json['first_name'] ?? "",
      address1: json['address1'] ?? "",
      address2: json['address2'] ?? "",
      city: json['city'] ?? "",
      state: json['province'] ?? "",
      country: json['country'] ?? "",
      countryCode: json['country_code'] ?? "", // 🔥 IMPORTANT
      zip: json['zip'] ?? "",
      phone: json['phone'] ?? "",
    );
  }

  // 👉 For UI display
  String get fullAddress {
    return "$address1, $address2, $city, $state, $country - $zip";
  }
}