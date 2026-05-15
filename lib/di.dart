import 'package:get_it/get_it.dart';
import 'package:memory_game/app/server/index.dart';
import 'package:memory_game/services/connectivity/network.dart';


final class Di {
  static GetIt service = GetIt.instance;

  static Future<void> init() async {
    service.registerLazySingleton<NetworkService>(() {
      final manager = SocketManager(SocketFactory(), SocketRegistry());
      return NetworkService(manager);
    }, dispose: (instance) => instance.dispose());

    service.registerLazySingleton<ServerService>(() {
      final networkService = Di.service<NetworkService>();
      final transport = TransportService(networkService);
      final router = MessageRouter();
      return ServerService(transport, router);
    });
  }
}