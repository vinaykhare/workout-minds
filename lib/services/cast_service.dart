import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CastState {
  final bool isConnected;
  final String? connectedDevice;
  final bool isScanning;
  final List<String> discoveredDevices;
  final bool isCasting;

  CastState({
    required this.isConnected,
    this.connectedDevice,
    required this.isScanning,
    required this.discoveredDevices,
    required this.isCasting,
  });

  CastState copyWith({
    bool? isConnected,
    String? connectedDevice,
    bool? isScanning,
    List<String>? discoveredDevices,
    bool? isCasting,
  }) {
    return CastState(
      isConnected: isConnected ?? this.isConnected,
      connectedDevice: connectedDevice ?? this.connectedDevice,
      isScanning: isScanning ?? this.isScanning,
      discoveredDevices: discoveredDevices ?? this.discoveredDevices,
      isCasting: isCasting ?? this.isCasting,
    );
  }
}

class CastNotifier extends StateNotifier<CastState> {
  CastNotifier()
      : super(CastState(
          isConnected: false,
          isScanning: false,
          discoveredDevices: [],
          isCasting: false,
        ));

  void scanForDevices() {
    state = state.copyWith(isScanning: true, discoveredDevices: []);
    // Simulate discovery delay of 1.5 seconds
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted && state.isScanning) {
        state = state.copyWith(
          isScanning: false,
          discoveredDevices: [
            'Living Room TV',
            'Master Bedroom Chromecast',
            'Workout Room FireTV',
            'Samsung Smart TV',
          ],
        );
      }
    });
  }

  void connectToDevice(String deviceName) {
    state = state.copyWith(isScanning: false, isConnected: false);
    // Simulate connection delay of 1 second
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        state = state.copyWith(
          isConnected: true,
          connectedDevice: deviceName,
          isCasting: false,
        );
      }
    });
  }

  void disconnect() {
    state = CastState(
      isConnected: false,
      isScanning: false,
      discoveredDevices: [],
      isCasting: false,
    );
  }

  void startCasting() {
    if (state.isConnected) {
      state = state.copyWith(isCasting: true);
    }
  }

  void stopCasting() {
    state = state.copyWith(isCasting: false);
  }
}

final castProvider = StateNotifierProvider<CastNotifier, CastState>((ref) {
  return CastNotifier();
});
