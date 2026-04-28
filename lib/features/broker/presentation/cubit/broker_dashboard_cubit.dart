import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_dashboard_data.dart';
import 'broker_dashboard_state.dart';

class BrokerDashboardCubit extends Cubit<BrokerDashboardState> {
  final GetDashboardData getDashboardData;

  BrokerDashboardCubit({required this.getDashboardData}) : super(BrokerDashboardInitial());

  Future<void> loadDashboard() async {
    emit(BrokerDashboardLoading());
    try {
      final data = await getDashboardData();
      emit(BrokerDashboardLoaded(data: data));
    } catch (e) {
      emit(BrokerDashboardError(message: e.toString()));
    }
  }
}
