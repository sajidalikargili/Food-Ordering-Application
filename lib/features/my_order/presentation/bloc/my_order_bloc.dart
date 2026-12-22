import 'package:code/features/my_order/data/repository/my_order_repository.dart';
import 'package:code/features/my_order/presentation/bloc/my_order_event.dart';
import 'package:code/features/my_order/presentation/bloc/my_order_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyOrderBloc extends Bloc<MyOrderEvent,MyOrderState> {
  MyOrderRepository myOrderRepository =MyOrderRepository();
  MyOrderBloc({required this.myOrderRepository}) :super(InitialMyOrderState()){
    on<LoadMyOrderEvent>(_loadMyOrder);
  }
  Future<void> _loadMyOrder(LoadMyOrderEvent event,Emitter<MyOrderState> emit) async{
      emit(LoadingMyOrderState());
    try{
      final items= await  myOrderRepository.getMyOrders();
      emit(LoadedMyOrderState(items: items));
    }catch(e){
      emit(ErrorMyOrderState(messagError: e.toString()));
    }
  }
}