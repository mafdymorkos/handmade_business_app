import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';

class BiometricSnapshot {
  const BiometricSnapshot({
    required this.isDeviceSupported,
    required this.canCheckBiometrics,
    required this.availableLabels,
  });

  final bool isDeviceSupported;
  final bool canCheckBiometrics;
  final List<String> availableLabels;

  bool get hasEnrolledBiometrics => availableLabels.isNotEmpty;
}

class BiometricResult {
  const BiometricResult({
    required this.success,
    this.errorCode,
    this.errorMessage,
  });

  final bool success;
  final String? errorCode;
  final String? errorMessage;
}

class BiometricService {
  BiometricService() : _auth = LocalAuthentication();

  final LocalAuthentication _auth;

  Future<BiometricSnapshot> getSnapshot() async {
    try {
      final canCheck = await _auth.canCheckBiometrics;
      final supported = await _auth.isDeviceSupported();
      final available = await _auth.getAvailableBiometrics();

      final labels = available
          .map((type) {
            switch (type) {
              case BiometricType.face:
                return 'Face';
              case BiometricType.fingerprint:
                return 'Fingerprint';
              case BiometricType.iris:
                return 'Iris';
              case BiometricType.strong:
                return 'Strong';
              case BiometricType.weak:
                return 'Weak';
            }
          })
          .toSet()
          .toList();

      return BiometricSnapshot(
        isDeviceSupported: supported,
        canCheckBiometrics: canCheck,
        availableLabels: labels,
      );
    } catch (_) {
      return const BiometricSnapshot(
        isDeviceSupported: false,
        canCheckBiometrics: false,
        availableLabels: [],
      );
    }
  }

  Future<BiometricResult> authenticate({
    required String reason,
  }) async {
    try {
      final didAuthenticate = await _auth.authenticate(
        localizedReason: reason,
        biometricOnly: false,
        persistAcrossBackgrounding: true,
        authMessages: const <AuthMessages>[
          AndroidAuthMessages(
            signInTitle: 'Biometric verification',
            cancelButton: 'Cancel',
          ),
        ],
      );

      return BiometricResult(success: didAuthenticate);
    } on LocalAuthException catch (e) {
      return BiometricResult(
        success: false,
        errorCode: e.code.name,
        errorMessage: e.toString(),
      );
    } catch (e) {
      return BiometricResult(
        success: false,
        errorCode: 'unknown',
        errorMessage: e.toString(),
      );
    }
  }
}
