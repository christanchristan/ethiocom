// address_model.dart
class AddressModel {
  String id;
  String street;
  String city;
  String state;
  String zipCode;
  bool selected;

  AddressModel({
    required this.id,
    required this.street,
    required this.city,
    required this.state,
    required this.zipCode,
    this.selected = false,
  });

  /// Convert AddressModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'street': street,
      'city': city,
      'state': state,
      'zipCode': zipCode,
      'selected': selected,
    };
  }

  /// Create AddressModel from JSON
  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id'] ?? '',
      street: json['street'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      zipCode: json['zipCode'] ?? '',
      selected: json['selected'] ?? false,
    );
  }
}
