class HouseProperty {
  final String id;
  final String imageUrl;
  final String name;
  final String? address;
  final String descriptions;
  final String location;
  final String? agentName;
  final String? agency;
  final String? contact;
  final String? email;
  final double price;
  final int bedrooms;
  final int bathrooms;

  HouseProperty({
    required this.id,
    required this.imageUrl,
    required this.name,
    required this.descriptions,
    required this.location,
    required this.address,
    required this.agentName,
    required this.agency,
    required this.contact,
    required this.email,
    required this.price,
    required this.bedrooms,
    required this.bathrooms,
  });
}
