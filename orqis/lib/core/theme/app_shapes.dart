import 'package:flutter/material.dart';

/// Design tokens for shapes (border radii, etc.) codified from Stitch.
class AppShapes {
  /// Small elements (chips, badges) - 4.0
  static const BorderRadius radiusSm = BorderRadius.all(Radius.circular(4.0));

  /// Medium elements (inputs, inner containers) - 8.0
  static const BorderRadius radiusMd = BorderRadius.all(Radius.circular(8.0));

  /// Large elements (cards, buttons) - 16.0
  static const BorderRadius radiusLg = BorderRadius.all(Radius.circular(16.0));

  /// Extra large / squircle containers - 24.0
  static const BorderRadius radiusXl = BorderRadius.all(Radius.circular(24.0));

  /// Main card radius - 24.0
  static const BorderRadius cardRadius = BorderRadius.all(Radius.circular(24.0));

  /// Circular elements
  static const BorderRadius radiusFull = BorderRadius.all(
    Radius.circular(999.0),
  );
}

