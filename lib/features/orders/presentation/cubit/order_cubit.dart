import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_recent_orders.dart';
import '../../domain/usecases/get_brokers.dart';
import '../../domain/usecases/create_order.dart';
import '../../domain/entities/order_entity.dart';
import 'order_state.dart';
import 'package:uuid/uuid.dart';

class OrderCubit extends Cubit<OrderState> {
  final GetRecentOrders getRecentOrders;
  final GetBrokers getBrokers;
  final CreateOrder createOrder;

  OrderCubit({
    required this.getRecentOrders,
    required this.getBrokers,
    required this.createOrder,
  }) : super(OrderInitial());

  Future<void> fetchRecentOrders() async {
    emit(OrderLoading());
    try {
      final orders = await getRecentOrders();
      emit(OrderLoaded(orders: orders));
    } catch (e) {
      emit(OrderError(message: e.toString()));
    }
  }

  Future<void> fetchBrokers() async {
    emit(OrderLoading());
    try {
      final brokers = await getBrokers();
      emit(BrokerLoaded(brokers: brokers));
    } catch (e) {
      emit(OrderError(message: e.toString()));
    }
  }

  Future<void> createNewOrder({
    required String pickupLocation,
    required String dropLocation,
    required String weight,
    required String quantity,
    required String notes,
  }) async {
    emit(OrderLoading());
    try {
      final newOrder = OrderEntity(
        id: 'ORD${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
        pickupLocation: pickupLocation,
        dropLocation: dropLocation,
        date: 'Pending',
        status: 'Pending',
      );
      await createOrder(newOrder);
      emit(OrderCreatedSuccess());
    } catch (e) {
      emit(OrderError(message: e.toString()));
    }
  }
}
