class AddressModelGeoCoding {
  final String street;
  final String subLocality;
  final String locality; // Municipality or city
  final String subAdministrativeArea;
  final String administrativeArea; // Province/State
  final String postalCode;
  final String country;

  AddressModelGeoCoding({
    required this.street,
    required this.subLocality,
    required this.locality,
    required this.subAdministrativeArea,
    required this.administrativeArea,
    required this.postalCode,
    required this.country,
  });
}
