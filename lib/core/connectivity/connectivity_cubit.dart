import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/core/cubit/base_cubit.dart';
import 'package:flutter_ecommerce_app/core/connectivity/network_info.dart';

part 'connectivity_state.dart';

class ConnectivityCubit extends BaseCubit<ConnectivityState> {
  final NetworkInfo _networkInfo;
  StreamSubscription<bool>? _subscription;

  ConnectivityCubit({required NetworkInfo networkInfo})
    : _networkInfo = networkInfo,
      super(const ConnectivityState(isConnected: true)) {
    _init();
  }

  Future<void> _init() async {
    final isConnected = await _networkInfo.isConnected;
    safeEmit(ConnectivityState(isConnected: isConnected));

    _subscription = _networkInfo.onConnectivityChanged.listen((isConnected) {
      safeEmit(ConnectivityState(isConnected: isConnected));
    });
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
