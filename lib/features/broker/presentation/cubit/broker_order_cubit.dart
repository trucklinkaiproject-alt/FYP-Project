import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_broker_orders.dart';
import 'broker_order_state.dart';

class BrokerOrderCubit extends Cubit<BrokerOrderState> {
  final GetBrokerOrders getBrokerOrders;

  BrokerOrderCubit({required this.getBrokerOrders}) : super(BrokerOrderInitial());

  Future<void> loadOrders() async {
    emit(BrokerOrderLoading());
    try {
      final list = await getBrokerOrders();
      emit(BrokerOrderLoaded(orders: list));
    } catch (e) {
      emit(BrokerOrderError(message: e.toString()));
    }
  }
}
