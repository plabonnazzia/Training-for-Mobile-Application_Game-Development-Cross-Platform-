class BdDivision {
  const BdDivision({
    required this.name,
    required this.latitude,
    required this.longitude,
  });

  final String name;
  final double latitude;
  final double longitude;
}

/// APPROXIMATE latitude/longitude coordinates for the headquarters cities of
/// Bangladesh's 8 administrative divisions, used for Open-Meteo weather queries.
const List<BdDivision> bdDivisions = [
  BdDivision(name: 'Dhaka', latitude: 23.8103, longitude: 90.4125),
  BdDivision(name: 'Chattogram', latitude: 22.3569, longitude: 91.7832),
  BdDivision(name: 'Rajshahi', latitude: 24.3745, longitude: 88.6042),
  BdDivision(name: 'Khulna', latitude: 22.8456, longitude: 89.5403),
  BdDivision(name: 'Barishal', latitude: 22.7010, longitude: 90.3535),
  BdDivision(name: 'Sylhet', latitude: 24.8949, longitude: 91.8687),
  BdDivision(name: 'Rangpur', latitude: 25.7439, longitude: 89.2752),
  BdDivision(name: 'Mymensingh', latitude: 24.7471, longitude: 90.4203),
];
