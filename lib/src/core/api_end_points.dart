class ApiEndpoints {
  static const String baseUrl = 'https://copcup.nextwys.com/api';

  static const String baseImageUrl =
      'https://pet-insta.nextwys.com/public/uploads/';

  /// ############################# [Auth] #############################
  static const String sendOtp = '$baseUrl/send-otp';
  static const String verifyOtp = '$baseUrl/verify-otp';
  static const String register = '$baseUrl/register';
  static const String login = '$baseUrl/login';
  static const String forgotPassword = '$baseUrl/forgot-password';
  static const String passwordReset = '$baseUrl/password/reset';
  static const String verifyResetOtp = '$baseUrl//verify-reset-otp';
  static const String verifyOtpforResetPassword = '$baseUrl/verify-reset-otp';

  /// ############################# [food catgory] #############################
  static const String createFoodCatagory = '$baseUrl/create-food-category';

  /// ############################# [Event Categories] #############################
  static const String allEventsCategory = '$baseUrl/all-event-categories';
  static const String deleteEventCategory = '$baseUrl/delete-event-category';
  static const String addEventCategory = '$baseUrl/create-event-category';
  static const String updateEventCategory = '$baseUrl/update-event-category';

  /// ############################# [Event] #############################
  static const String allEvents = '$baseUrl/allEvents';
  static const String addEvent = '$baseUrl/createEvent';
  static const String updateEvent = '$baseUrl/updateEvent';
  static const String deleteEvent = '$baseUrl/deleteEvent';
}
