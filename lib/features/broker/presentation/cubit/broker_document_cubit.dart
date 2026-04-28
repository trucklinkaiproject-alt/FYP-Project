import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_document.dart';
import 'broker_document_state.dart';

class BrokerDocumentCubit extends Cubit<BrokerDocumentState> {
  final GetDocument getDocument;

  BrokerDocumentCubit({required this.getDocument}) : super(BrokerDocumentInitial());

  Future<void> loadDocument(String orderId) async {
    emit(BrokerDocumentLoading());
    try {
      final doc = await getDocument(orderId);
      emit(BrokerDocumentLoaded(document: doc));
    } catch (e) {
      emit(BrokerDocumentError(message: e.toString()));
    }
  }
}
