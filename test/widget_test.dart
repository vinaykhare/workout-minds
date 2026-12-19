import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workout_minds/services/cast_service.dart';

void main() {
  group('CastService Tests', () {
    test('initial state is disconnected', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final state = container.read(castProvider);
      expect(state.isConnected, isFalse);
      expect(state.isScanning, isFalse);
      expect(state.discoveredDevices, isEmpty);
      expect(state.connectedDevice, isNull);
    });

    test('scanning triggers scanning state', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(castProvider.notifier);
      
      notifier.scanForDevices();
      
      final state = container.read(castProvider);
      expect(state.isScanning, isTrue);
      expect(state.discoveredDevices, isEmpty);
    });

    test('connectToDevice connects to the device', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(castProvider.notifier);
      
      notifier.connectToDevice('Living Room TV');
      
      // Wait for the simulated connection delay (1 second)
      await Future.delayed(const Duration(milliseconds: 1100));
      
      final state = container.read(castProvider);
      expect(state.isConnected, isTrue);
      expect(state.connectedDevice, 'Living Room TV');
    });

    test('disconnect clears cast state', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(castProvider.notifier);
      
      notifier.connectToDevice('Living Room TV');
      await Future.delayed(const Duration(milliseconds: 1100));
      
      expect(container.read(castProvider).isConnected, isTrue);
      
      notifier.disconnect();
      
      final state = container.read(castProvider);
      expect(state.isConnected, isFalse);
      expect(state.connectedDevice, isNull);
      expect(state.discoveredDevices, isEmpty);
    });
  });
}
