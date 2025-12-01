import '../../../utils/formatters/formatter.dart';

class UserModel {
  // keep final which do not want to update
  final String id;
  String firstName;
  String lastName;
  final String username;
  final String email;
  String phoneNumber;
  String profilePicture;
   String password;
  

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.email,
    required this.phoneNumber,
     required this.password,
    required this.profilePicture,
   
   
  });

  /// Helper Function to get the full name
  String get fullName => '$firstName $lastName';

  /// helper Function to format phone number
  String get formattedPhoneNo => HkFormatter.formatPhoneNumber(phoneNumber);

  /// Static function to split full name into first name and last name
  static List<String> nameParts(String fullName) => fullName.split(" ");

  /// static function to generate a username from full name
  static String generateUsername(String fullName) {
    List<String> nameParts = fullName.split(" ");
    String firstName = nameParts[0].toLowerCase();
    String lastName = nameParts.length > 1 ? nameParts[1].toLowerCase() : "";

    String camelCaseUsername = "$firstName$lastName";
    String usernameWithPrefix = "hk_$camelCaseUsername";

    return usernameWithPrefix;
  }

  /// static function to create an empty user model
  static UserModel empty() => UserModel(
        id: "",
        firstName: "",
        lastName: "",
        username: "",
        email: "",
        phoneNumber: "",
        password: "",
        profilePicture: "",
      );

  /// Convert UserModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'Id': id,
      'FirstName': firstName,
      'LastName': lastName,
      'Username': username,
      'Email': email,
      'PhoneNumber': phoneNumber,
      'ProfilePicture': profilePicture,
    };
  }

  /// Create UserModel from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['Id'] ?? '',
      firstName: json['FirstName'] ?? '',
      lastName: json['LastName'] ?? '',
      username: json['Username'] ?? '',
      email: json['Email'] ?? '',
      password: json['Email'] ?? '',
      phoneNumber: json['PhoneNumber'] ?? '',
      profilePicture: json['ProfilePicture'] ?? '',
    );
  }

  @override
  String toString() {
    return 'User: $fullName, Email: $email, Phone: $phoneNumber';
  }
}
