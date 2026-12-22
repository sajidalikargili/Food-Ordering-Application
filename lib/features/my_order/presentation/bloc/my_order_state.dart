import 'package:code/features/my_order/data/model/order_model.dart';
import 'package:equatable/equatable.dart';
abstract class MyOrderState extends Equatable {
  const MyOrderState();
  @override
  List<Object?> get props => [];
}
class InitialMyOrderState extends MyOrderState{
  const InitialMyOrderState();
}
class LoadingMyOrderState extends MyOrderState{
   const LoadingMyOrderState();
}
class LoadedMyOrderState extends MyOrderState{
  List<OrderModel> items;
  LoadedMyOrderState({required this.items});
}
class ErrorMyOrderState extends MyOrderState{
  String messagError;
  ErrorMyOrderState({required this.messagError});
}
