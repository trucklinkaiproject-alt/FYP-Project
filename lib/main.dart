import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'core/router/app_router.dart';
import 'features/orders/domain/repositories/order_repository.dart';
import 'features/orders/data/repositories/mock_order_repository_impl.dart';
import 'features/orders/domain/usecases/get_recent_orders.dart';
import 'features/orders/domain/usecases/get_brokers.dart';
import 'features/orders/domain/usecases/create_order.dart';
import 'features/orders/presentation/cubit/order_cubit.dart';

// Broker imports
import 'features/broker/domain/repositories/broker_repository.dart';
import 'features/broker/data/repositories/mock_broker_repository_impl.dart';
import 'features/broker/domain/usecases/get_dashboard_data.dart';
import 'features/broker/domain/usecases/get_requests.dart';
import 'features/broker/domain/usecases/submit_quote.dart';
import 'features/broker/domain/usecases/get_transporters.dart';
import 'features/broker/domain/usecases/assign_transport.dart';
import 'features/broker/domain/usecases/get_broker_orders.dart';
import 'features/broker/domain/usecases/get_document.dart';
import 'features/broker/presentation/cubit/broker_dashboard_cubit.dart';
import 'features/broker/presentation/cubit/broker_request_cubit.dart';
import 'features/broker/presentation/cubit/broker_transport_cubit.dart';
import 'features/broker/presentation/cubit/broker_order_cubit.dart';
import 'features/broker/presentation/cubit/broker_document_cubit.dart';

final sl = GetIt.instance; // Service Locator

void setupLocator() {
  // --- Shipper/Customer ---
  sl.registerLazySingleton<OrderRepository>(() => MockOrderRepositoryImpl());
  sl.registerLazySingleton(() => GetRecentOrders(sl()));
  sl.registerLazySingleton(() => GetBrokers(sl()));
  sl.registerLazySingleton(() => CreateOrder(sl()));
  sl.registerFactory(
    () => OrderCubit(getRecentOrders: sl(), getBrokers: sl(), createOrder: sl()),
  );

  // --- Broker Module ---
  sl.registerLazySingleton<BrokerRepository>(() => MockBrokerRepositoryImpl());
  sl.registerLazySingleton(() => GetDashboardData(sl()));
  sl.registerLazySingleton(() => GetRequests(sl()));
  sl.registerLazySingleton(() => SubmitQuote(sl()));
  sl.registerLazySingleton(() => GetTransporters(sl()));
  sl.registerLazySingleton(() => AssignTransport(sl()));
  sl.registerLazySingleton(() => GetBrokerOrders(sl()));
  sl.registerLazySingleton(() => GetDocument(sl()));

  sl.registerFactory(() => BrokerDashboardCubit(getDashboardData: sl()));
  sl.registerFactory(() => BrokerRequestCubit(getRequests: sl(), submitQuote: sl()));
  sl.registerFactory(() => BrokerTransportCubit(getTransporters: sl(), assignTransport: sl()));
  sl.registerFactory(() => BrokerOrderCubit(getBrokerOrders: sl()));
  sl.registerFactory(() => BrokerDocumentCubit(getDocument: sl()));
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupLocator();
  runApp(const TruckLinkApp());
}

class TruckLinkApp extends StatelessWidget {
  const TruckLinkApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<OrderCubit>(create: (_) => sl<OrderCubit>()),
        // Broker providers
        BlocProvider<BrokerDashboardCubit>(create: (_) => sl<BrokerDashboardCubit>()),
        BlocProvider<BrokerRequestCubit>(create: (_) => sl<BrokerRequestCubit>()),
        BlocProvider<BrokerTransportCubit>(create: (_) => sl<BrokerTransportCubit>()),
        BlocProvider<BrokerOrderCubit>(create: (_) => sl<BrokerOrderCubit>()),
        BlocProvider<BrokerDocumentCubit>(create: (_) => sl<BrokerDocumentCubit>()),
      ],
      child: MaterialApp(
        title: 'TruckLink AI',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          fontFamily:
              'Roboto', // Default fallback, but UI matching implies system sans-serif like Roboto/SF Pro
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        initialRoute: AppRouter.roleSelection,
        onGenerateRoute: AppRouter.generateRoute,
      ),
    );
  }
}
