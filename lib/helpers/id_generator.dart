var _counter = 0;

/// Returns an id that is unique on this device, also for calls that happen
/// within the same clock tick.
String newId() {
  final time = DateTime.now().microsecondsSinceEpoch.toRadixString(36);
  return '$time-${(_counter++).toRadixString(36)}';
}
