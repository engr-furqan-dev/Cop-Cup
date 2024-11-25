import 'package:flutter_application_copcup/src/core/api_helper.dart';

class ResponsibleAuthRepository {
  final ApiHelper _apiHelper = ApiHelper();

  // Future<OtpResponse> sendOtp({
  //   required UserProfile user,
  //   required String password,
  // }) async {
  //   try {
  //     final data = {
  //       'email': user.email,
  //       'name': user.name + user.surname,
  //       'password': password,
  //       'phoneNumber': user.phonenumber,
  //     };

  //     final response = await _apiHelper.postRequest(
  //       endpoint: ApiEndpoints.sendOtp,
  //       data: data,
  //     );

  //     if (response.statusCode == 200) {
  //       final responseBody = jsonDecode(response.body);
  //       final message = responseBody["message"] ?? "OTP sent successfully";
  //       log('OTP sent successfully to $user.email');
  //       return OtpResponse(success: true, mesage: message);
  //     } else {
  //       final message = response.body ?? "Failed to send OTP";
  //       log('Failed to send OTP: $message');
  //       return OtpResponse(success: false, mesage: message);
  //     }
  //   } catch (e) {
  //     log('Error sending OTP: $e');
  //     return OtpResponse(
  //         success: false, mesage: "An error occurred while sending OTP");
  //   }
  // }

  // static UserProfile? userProfile;
  // Future<bool> verifyOtp(
  //     {required UserProfile userprofile,
  //     required String otpCode,
  //     required String password}) async {
  //   try {
  //     final data = {
  //       'otp': otpCode,
  //       'password': password,
  //       'email': userprofile.email,
  //       'userprofile': userprofile,
  //       'name': userprofile.name,
  //       'sur_name': userprofile.name,
  //       'contact_number': userprofile.phonenumber,
  //     };

  //     final response = await _apiHelper.postRequest(
  //       endpoint: ApiEndpoints.verifyOtp,
  //       data: data,
  //     );

  //     if (response.statusCode == 200) {
  //       log('OTP verified successfully for $otpCode');
  //       return true;
  //     } else {
  //       log('Failed to verify OTP: ${response.body}');
  //       return false;
  //     }
  //   } catch (e) {
  //     log('Error verifying OTP: $e');
  //     return false;
  //   }
  // }

  // Future<bool> loginUser({
  //   required String email,
  //   required String password,
  //   required String fcmToken,
  // }) async {
  //   try {
  //     final data = {
  //       'email': email,
  //       'password': password,
  //       'fcm_token': fcmToken,
  //     };
  //     log(data.toString());
  //     final response = await _apiHelper.postRequest(
  //       endpoint: ApiEndpoints.login,
  //       data: data,
  //     );
  //     log(data.toString());

  //     if (response.statusCode == 200) {
  //       log('Login successful for $email');
  //       log('Login $password');

  //       final responseBody = jsonDecode(response.body);
  //       String accessToken = responseBody['access_token'];

  //       await SharedPrefHelper.saveAccessToken(accessToken);
  //       await SharedPrefHelper.saveBool(isLoggedInText, true);

  //       return true;
  //     } else {
  //       log('Login $password');
  //       log('Login failed: ${response.body}');
  //       return false;
  //     }
  //   } catch (e) {
  //     log('Login error: $e');
  //     return false;
  //   }
  // }

  // Future<bool> registerUser(
  //     String email, num otpCode, String password, String fcmToken) async {
  //   try {
  //     final data = {
  //       'name': 'zargul',
  //       'email': email,
  //       'password': password,
  //       'otp': otpCode,
  //       'fcm_token': fcmToken
  //     };
  //     log(fcmToken);
  //     final response = await _apiHelper.postRequest(
  //       endpoint: ApiEndpoints.register,
  //       data: data,
  //     );

  //     if (response.statusCode == 302) {
  //       log('Redirecting to: ${response.headers['location']}');
  //       log('Response: ${response.body}');
  //       return false;
  //     }

  //     if (response.statusCode == 200) {
  //       log('verified $email');
  //       final responseBody = jsonDecode(response.body);

  //       String accessToken = responseBody['access_token'];
  //       log('accessToken $accessToken');

  //       StaticData.accessToken = accessToken;
  //       await SharedPrefHelper.saveAccessToken(accessToken);
  //       SharedPrefHelper.saveBool('isLoggedIn', true);

  //       return true;
  //     } else {
  //       log('Failed: ${response.body}');
  //       return false;
  //     }
  //   } catch (e) {
  //     log('Error: $e');
  //     return false;
  //   }
  // }
}
