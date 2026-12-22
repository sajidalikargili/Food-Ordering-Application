import 'package:code/features/my_order/data/model/order_model.dart';
import 'package:flutter/material.dart';

class MyOrderDetailScreen extends StatelessWidget {
  final OrderModel order;

  const MyOrderDetailScreen({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Details'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order information
            Text(
              'Order Information',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 12),

            _detailRow('Order ID',context, order.id),
            _detailRow('Status',context, order.status),
            _detailRow(
              'Date',
              context,
              order.createdAt?.toString() ?? 'Not available'
            ),

            const SizedBox(height: 20),

            // Delivery address
            Text(
              'Delivery Address',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 10),

            _detailRow('Address',context, order.address),

            const SizedBox(height: 20),

            // Ordered items
            Text(
              'Ordered Items (${order.items.length})',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 10),

            ...order.items.map((item) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: colorScheme.outline.withOpacity(.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.name,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text('Rs. ${item.totalPrice}'),
                      ],
                    ),

                    const SizedBox(height: 5),

                    Text('Quantity: ${item.quantity}'),
                    Text('Price: Rs. ${item.price}'),

                    if (item.extras.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      const Text(
                        'Extras:',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      ...item.extras.map((extra) {
                        return Text(
                          '${extra.name} - Rs. ${extra.price}',
                        );
                      }),
                    ],
                  ],
                ),
              );
            }),

            const SizedBox(height: 20),

            // Payment summary
            Text(
              'Payment Summary',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 10),

            _detailRow('Subtotal',context ,'Rs. ${order.subTotal}'),
            _detailRow('Delivery Fee',context, 'Rs. ${order.deliveryFee}'),

            const Divider(height: 20),

            _detailRow(
              'Total',
              context,
              'Rs. ${order.total}',
              isBold: true,
            ),

            const SizedBox(height: 12),

            _detailRow('Payment Method',context, order.paymentMethod),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(
      String title,
      BuildContext context,
      String value, {
        bool isBold = false,
      }) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.bodyMedium,
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

