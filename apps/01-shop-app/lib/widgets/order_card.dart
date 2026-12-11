import 'dart:math' as math;

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../models/order.dart';
import '../utils/currency_formatter.dart';

class OrderCard extends StatefulWidget {
  const OrderCard({
    super.key,
    required this.order,
  });

  final OrderItem order;

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final formattedDate =
        DateFormat('dd MMM yyyy, hh:mm a').format(widget.order.dateTime.toLocal());
    final expandedHeight =
        math.min(widget.order.products.length * 28.0 + 32.0, 180.0);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeInOut,
      margin: EdgeInsets.symmetric(
        horizontal: 12,
        vertical: _expanded ? 10 : 6,
      ),
      child: Card(
        margin: EdgeInsets.zero,
        child: Column(
          children: [
            ListTile(
              title: Text(CurrencyFormatter.formatBdt(widget.order.amount)),
              subtitle: Text(formattedDate),
              trailing: Semantics(
                label: _expanded
                    ? 'Collapse order details'
                    : 'Expand order details',
                button: true,
                child: IconButton(
                  constraints:
                      const BoxConstraints(minWidth: 48, minHeight: 48),
                  tooltip: _expanded ? 'Collapse order' : 'Expand order',
                  icon:
                      Icon(_expanded ? Icons.expand_less : Icons.expand_more),
                  onPressed: () {
                    setState(() {
                      _expanded = !_expanded;
                    });
                  },
                ),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
              height: _expanded ? expandedHeight : 0,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView(
                children: [
                  const Divider(),
                  for (final prod in widget.order.products)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              prod.title,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w500),
                            ),
                          ),
                          Text(
                            '${prod.quantity}x ${CurrencyFormatter.formatBdt(prod.price)}',
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
