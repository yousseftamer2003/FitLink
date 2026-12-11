import 'package:flutter/widgets.dart';

/// Flips its child horizontally while the app runs right-to-left.
///
/// Material icons that point along the reading direction already mirror
/// themselves through [IconData.matchTextDirection], but SVG assets have no
/// such switch. Arrows and chevrons drawn as SVG go through this widget so a
/// back arrow points right and a forward chevron points left in Arabic.
class RtlMirror extends StatelessWidget {
  const RtlMirror({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (Directionality.of(context) == TextDirection.ltr) {
      return child;
    }

    return Transform.flip(flipX: true, child: child);
  }
}
