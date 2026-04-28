import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_transporters.dart';
import '../../domain/usecases/assign_transport.dart';
import 'broker_transport_state.dart';

class BrokerTransportCubit extends Cubit<BrokerTransportState> {
  final GetTransporters getTransporters;
  final AssignTransport assignTransport;

  BrokerTransportCubit({
    required this.getTransporters,
    required this.assignTransport,
  }) : super(BrokerTransportInitial());

  Future<void> loadTransporters(String requestId) async {
    emit(BrokerTransportLoading());
    try {
      final list = await getTransporters(requestId);
      emit(BrokerTransportLoaded(transporters: list));
    } catch (e) {
      emit(BrokerTransportError(message: e.toString()));
    }
  }

  void selectTransporter(String transporterId) {
    if (state is BrokerTransportLoaded) {
      final currentState = state as BrokerTransportLoaded;
      final updatedList = currentState.transporters.map((t) {
        return t.copyWith(isSelected: t.id == transporterId);
      }).toList();
      emit(currentState.copyWith(transporters: updatedList, selectedTransporterId: transporterId));
    }
  }

  Future<void> confirmAssignment(String requestId) async {
    if (state is BrokerTransportLoaded) {
      final currentState = state as BrokerTransportLoaded;
      if (currentState.selectedTransporterId != null) {
        emit(BrokerTransportLoading());
        try {
          await assignTransport(requestId, currentState.selectedTransporterId!);
          emit(BrokerTransportAssigned());
        } catch (e) {
          emit(BrokerTransportError(message: e.toString()));
        }
      }
    }
  }
}
