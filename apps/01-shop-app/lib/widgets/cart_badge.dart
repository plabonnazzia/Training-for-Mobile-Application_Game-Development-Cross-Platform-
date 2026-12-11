import 'package:material_ui/material_ui.dart';

class CartBadge extends StatelessWidget {
  const CartBadge({
    super.key,
    required this.value,
    required this.child,
  });

  final int value;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Badge(
      isLabelVisible: value > 0,
      label: Text('$value'),
      child: child,
    );
  }
}
