import 'package:code/core/route/app_routes.dart';
import 'package:code/core/util/helper_method.dart';
import 'package:code/features/my_order/data/model/order_model.dart';
import 'package:code/features/my_order/presentation/bloc/my_order_bloc.dart';
import 'package:code/features/my_order/presentation/bloc/my_order_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../review/presentation/screen/review_screen.dart';

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({super.key});

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen> {
  int selectedTab = 0;
  List<OrderModel> orderList = [];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'My Orders',
          style: theme.textTheme.titleMedium?.copyWith(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildTab(title: 'Active', index: 0),
              ),
              Expanded(
                child: _buildTab(title: 'Previous', index: 1),
              ),
            ],
          ),
          const SizedBox(height: 10),

          Expanded(
            child: BlocBuilder<MyOrderBloc, MyOrderState>(
              builder: (context, state) {
                if (state is InitialMyOrderState ||
                    state is LoadingMyOrderState) {
                  return const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  );
                }

                if (state is LoadedMyOrderState) {
                  final allOrders = state.items;

                  final activeStatuses = [
                    'confirmed',
                    'preparing',
                    'out_for_delivery',
                  ];

                  final orders = selectedTab == 0
                      ? allOrders.where((order) =>
                      activeStatuses.contains(
                        order.status.trim().toLowerCase(),
                      )).toList()
                      : allOrders.where((order) =>
                      ['delivered', 'cancelled'].contains(
                        order.status.trim().toLowerCase(),
                      )).toList();

                  if (orders.isEmpty) {
                    return Center(
                      child: Text(
                        selectedTab == 0
                            ? 'No active orders found'
                            : 'No previous orders found',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurface.withOpacity(.6),
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    itemCount: orders.length,
                    itemBuilder: (context, index) {
                      return _buildOrderCard(orders[index], index,(){
                        Navigator.pushNamed(context,AppRoutes.detail_my_order,arguments: orders[index]);
                      });
                    },
                  );
                }

                return const Center(
                  child: Text('Unable to load orders'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }


  // ================= TAB =================

  Widget _buildTab({
    required String title,
    required int index,
  }) {
    final bool isSelected = selectedTab == index;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected
                  ? colorScheme.primary
                  : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? colorScheme.primary : colorScheme.onSurface
                    .withOpacity(.55)

            ),
          ),
        ),
      ),
    );
  }

  // ================= ORDER CARD =================

  Widget _buildOrderCard(OrderModel order, int index ,VoidCallback onclick) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final status = order.status.replaceAll('_', ' ');

    final date = order.createdAt != null
        ? order.createdAt!
        .toString()
        .split('.')
        .first
        : 'Date unavailable';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colorScheme.outline.withOpacity(.15),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.onSurface.withOpacity(.06),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Order ${order.id}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withOpacity(.10),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          Text(
            date,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurface.withOpacity(.55),
            ),
          ),

          const SizedBox(height: 10),

          ...HelperMethod.groupOrderItems(order.items).map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${item.quantity}x ${item.name}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 13,
                      ),
                    ),
                  ),
                  Text(
                    'Rs. ${item.totalPrice}',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 8),

          Divider(color: colorScheme.outline.withOpacity(.15)),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total: Rs. ${order.total}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              GestureDetector(
                onTap: () {
                 onclick();
                },
                child: Text(
                  'View Details',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          if (order.status == 'delivered') ...[
            const SizedBox(height: 12),

            ...order.items.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: SizedBox(
                  width: double.infinity,
                  height: 42,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ReviewScreen(
                            product: item,
                            userId: order.userId,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.star_rounded),
                    label: Text('Review ${item.name}'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colorScheme.primary,
                      side: BorderSide(color: colorScheme.primary),
                    ),
                  ),
                ),
              );
            }),
          ]

        ],
      ),
    );
  }
}
