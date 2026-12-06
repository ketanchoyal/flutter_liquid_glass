import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:liquid_glass_renderer/src/plan/read_layout.dart';

void main() {
  test('a frost copy of 16 device pixels a pixel lays out, as the '
      "policy's maxFrostShare lets a wide frost ask", () {
    final layout = ReadLayout.resolve(
      devicePixelRatio: 3,
      askedShare: 16,
      atScreen: false,
      reads: const Rect.fromLTWH(40, 60, 120, 80),
      screen: const Rect.fromLTWH(0, 0, 300, 400),
      clip: null,
      nestsGlass: false,
      shaderFrost: 12,
      frostLeftOut: 0,
      filter: null,
      imageBlur: null,
    );
    expect(layout.share, 16);
  });
}
