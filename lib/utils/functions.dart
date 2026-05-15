import 'dart:math' as math;


int randint(int high, [int low = 0, int? seed]) {
  final random = math.Random(seed);
  return low + random.nextInt(high - low);
}

double randomRotation(int maxAngle, [int? seed]) {
  final random = math.Random(seed);
  final delta = maxAngle.abs().toDouble();
  final angleDeg = random.nextDouble() * (2 * delta) - delta;
  return angleDeg * math.pi / 180.0;
}

Iterable<int> countSequence([int start = 0, int step = 1]) sync* {
  while (true) {
    yield start;
    start += step;
  }
}
