class Customer {
  final String id;
  final String firstName;
  final String lastName;
  final String phone;
  final String email;
  final String address1;
  final String address2;
  final String country;
  final String city;
  final String state;
  final String zipcode;

  const Customer({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.email,
    required this.address1,
    this.address2 = '',
    this.country = '',
    required this.city,
    required this.state,
    required this.zipcode,
  });

  String get fullName => '$firstName $lastName';

  String get initials =>
      '${firstName.isNotEmpty ? firstName[0] : ''}${lastName.isNotEmpty ? lastName[0] : ''}'
          .toUpperCase();

  Customer copyWith({
    String? firstName,
    String? lastName,
    String? phone,
    String? email,
    String? address1,
    String? address2,
    String? country,
    String? city,
    String? state,
    String? zipcode,
  }) {
    return Customer(
      id: id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      address1: address1 ?? this.address1,
      address2: address2 ?? this.address2,
      country: country ?? this.country,
      city: city ?? this.city,
      state: state ?? this.state,
      zipcode: zipcode ?? this.zipcode,
    );
  }
}
