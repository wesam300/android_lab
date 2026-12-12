/// Arguments passed from Screen 1 to Screen 2 / Screen 3.
///
/// Android counterpart: `intent.putExtra("key", value)` read back with
/// `intent.getStringExtra("key")`.
class Lab4Arguments {
  const Lab4Arguments({
    required this.firstText,
    required this.secondText,
    this.city,
  });

  final String firstText;
  final String secondText;

  /// Sent to Screen 3: the name of the city (Saint Petersburg).
  final String? city;
}
