import 'package:get/get.dart';
import '../../../data/models/models.dart';
import '../../../data/services/mock_api_service.dart';
import '../../../data/services/storage_service.dart';

/// Authentication controller handling login, signup, OTP, and session
class AuthController extends GetxController {
  final MockApiService _api = MockApiService.instance;

  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final RxBool isLoggedIn = false.obs;
  final RxString selectedRole = ''.obs;
  final RxBool otpSent = false.obs;
  final RxBool otpVerified = false.obs;

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  /// Check if user is already logged in
  void checkLoginStatus() {
    isLoggedIn.value = StorageService.isLoggedIn;
    if (isLoggedIn.value) {
      currentUser.value = StorageService.getUser();
      selectedRole.value = StorageService.userRole ?? '';
    }
  }

  /// Set role selection
  void setRole(String role) {
    selectedRole.value = role;
  }

  /// Login with email and password
  Future<bool> login(String email, String password) async {
    try {
      isLoading.value = true;
      error.value = '';

      final user = await _api.login(email, password);
      if (user != null) {
        currentUser.value = user;
        await StorageService.setUser(user);
        await StorageService.setUserToken('mock_token_${user.id}');
        isLoggedIn.value = true;
        selectedRole.value = user.role;
        return true;
      } else {
        // For demo, create a mock user on any login attempt
        final mockUser = UserModel(
          id: 'user_${DateTime.now().millisecondsSinceEpoch}',
          fullName: email.split('@').first.replaceAll('.', ' '),
          email: email,
          phone: '+919876543210',
          role: selectedRole.value.isEmpty ? 'namazi' : selectedRole.value,
          followedMasjids: ['masjid_1', 'masjid_2'],
          favouriteMasjidId: 'masjid_1',
          masjidId: selectedRole.value == 'masjid' ? 'masjid_1' : null,
        );
        currentUser.value = mockUser;
        await StorageService.setUser(mockUser);
        await StorageService.setUserToken('mock_token_${mockUser.id}');
        isLoggedIn.value = true;
        return true;
      }
    } catch (e) {
      error.value = 'Login failed. Please try again.';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Signup with role
  Future<bool> signup({
    required String fullName,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      error.value = '';

      final user = await _api.signup(
        fullName: fullName,
        email: email,
        phone: phone,
        password: password,
        role: selectedRole.value,
      );

      currentUser.value = user;
      await StorageService.setUser(user);
      await StorageService.setUserToken('mock_token_${user.id}');
      isLoggedIn.value = true;
      return true;
    } catch (e) {
      error.value = 'Signup failed. Please try again.';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Send OTP
  Future<bool> sendOtp(String email) async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(milliseconds: 800));
      otpSent.value = true;
      return true;
    } catch (e) {
      error.value = 'Failed to send OTP';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Verify OTP
  Future<bool> verifyOtp(String otp) async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(milliseconds: 600));
      // Mock: any 6-digit OTP is valid
      if (otp.length == 6) {
        otpVerified.value = true;
        return true;
      }
      error.value = 'Invalid OTP';
      return false;
    } catch (e) {
      error.value = 'OTP verification failed';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Reset password
  Future<bool> resetPassword(String email) async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(milliseconds: 800));
      return true;
    } catch (e) {
      error.value = 'Failed to reset password';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Logout
  Future<void> logout() async {
    await StorageService.clearSession();
    currentUser.value = null;
    isLoggedIn.value = false;
    selectedRole.value = '';
    otpSent.value = false;
    otpVerified.value = false;
  }

  /// Check if current user is masjid admin
  bool get isMasjidAdmin => currentUser.value?.role == 'masjid';

  /// Check if current user is namazi
  bool get isNamazi => currentUser.value?.role == 'namazi';
}
