/// Arguments passed from Screen 1 to Screen 2.
///
/// Android counterpart: `intent.putExtra("key", value)` read back with
/// `intent.getStringExtra("key")`.
class Lab4Arguments {
  const Lab4Arguments({required this.firstText, required this.secondText});

  final String firstText;
  final String secondText;
}
