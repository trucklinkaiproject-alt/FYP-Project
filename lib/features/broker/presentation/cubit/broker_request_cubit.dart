import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_requests.dart';
import '../../domain/usecases/submit_quote.dart';
import 'broker_request_state.dart';

class BrokerRequestCubit extends Cubit<BrokerRequestState> {
  final GetRequests getRequests;
  final SubmitQuote submitQuote;

  BrokerRequestCubit({
    required this.getRequests,
    required this.submitQuote,
  }) : super(BrokerRequestInitial());

  Future<void> loadRequests() async {
    emit(BrokerRequestLoading());
    try {
      final list = await getRequests();
      emit(BrokerRequestLoaded(requests: list));
    } catch (e) {
      emit(BrokerRequestError(message: e.toString()));
    }
  }

  Future<void> sendQuote(String requestId, double price) async {
    emit(BrokerRequestLoading());
    try {
      await submitQuote(requestId, price);
      emit(BrokerQuoteSubmitted());
    } catch (e) {
      emit(BrokerRequestError(message: e.toString()));
    }
  }
}
