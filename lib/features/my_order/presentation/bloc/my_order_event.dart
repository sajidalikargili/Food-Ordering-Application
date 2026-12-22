import 'package:equatable/equatable.dart';
abstract class MyOrderEvent extends Equatable {
  const MyOrderEvent();
  @override
  List<Object?> get props => [];
}
class LoadMyOrderEvent extends MyOrderEvent{
  const LoadMyOrderEvent();
}