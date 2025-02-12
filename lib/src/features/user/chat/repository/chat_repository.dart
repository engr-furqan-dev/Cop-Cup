import 'dart:convert';
import 'dart:developer';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:flutter_application_copcup/src/features/user/chat/model/chat_room_model.dart';
import 'package:flutter_application_copcup/src/features/user/chat/model/messge_model.dart';
import 'package:fpdart/fpdart.dart';

class ChatRepository {
  final ApiHelper _apiHelper = ApiHelper();

  //! Create Chat Room
// Future<Either<String, ChatRoomModel>> createChatRoom({
//   required String type,
//   required List<int> members,
// }) async {
//   print("token is ${StaticData.accessToken}");
//   try {
//     final data = {
//       "type": type,
//       "members": members,
//     };
//     log('data is ${data}');
//     final response = await _apiHelper.postRequest(
//       endpoint: "${ApiEndpoints.createChatRoom}",
//       data: data,
//       authToken: StaticData.accessToken,
//     );

//     if (response.statusCode == 200 || response.statusCode == 201) {
//       final responseBody = jsonDecode(response.body);
//       final chatRoomData = responseBody['chat_room'];
//       log('create chat Room response: ${responseBody['status']}');
//       final chatRoomModel = ChatRoomModel.fromMap(chatRoomData);

//       return Right(chatRoomModel);
//     } else {
//       log("repository response is ${response.body}");
//       return Left("${response.statusCode}: Something went wrong");
//     }
//   } catch (e) {
//     log('Error create chat room: $e');
//     return Left('Error create chat room: $e');
//   }
// }

  Future<Either<String, ChatRoomModel>> createChatRoom({
    required String type,
    required List<int> members,
  }) async {
    print("token is ${StaticData.accessToken}");
    try {
      final data = {
        "type": type,
        "members": members,
      };
      log('data is ${data}');
      final response = await _apiHelper.postRequest(
        endpoint: "${ApiEndpoints.createChatRoom}",
        data: data,
        authToken: StaticData.accessToken,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseBody = jsonDecode(response.body);
        log('create chat Room response: ${responseBody['status']}');

        // Extracting the correct key
        final chatRoomData = responseBody['data']; // ✅ FIXED HERE

        final chatRoomModel = ChatRoomModel.fromMap(chatRoomData);
        return Right(chatRoomModel);
      } else {
        log("repository response is ${response.body}");
        return Left("${response.statusCode}: Something went wrong");
      }
    } catch (e) {
      log('Error create chat room: $e');
      return Left('Error create chat room: $e');
    }
  }

  //! Get List of Chat Room
  Future<Either<String, ChatRoomsModel>> getChatRooms() async {
    print("token is ${StaticData.accessToken}");
    try {
      final response = await _apiHelper.getRequest(
        endpoint: "${ApiEndpoints.listChatRooms}",
        authToken: StaticData.accessToken,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseBody = jsonDecode(response.body);

        final data = responseBody['data'];

        return Right(ChatRoomsModel.fromJson(data));
      } else {
        log("repository response is ${response.body}");
        return Left("${response.statusCode}: Something went wrong");
      }
    } catch (e) {
      log('Error Fetching chat room: $e');
      return Left('Error Fetching chat room: $e');
    }
  }

  //! Send Message
  Future<Either<String, String>> sendMessage({
    required int chatRoomID,
    required String message,
  }) async {
    print("token is ${StaticData.accessToken}");
    final data = {
      "message": message,
    };
    try {
      final response = await _apiHelper.postRequest(
        endpoint: "${ApiEndpoints.sendMessage}/${chatRoomID}",
        data: data,
        authToken: StaticData.accessToken,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseBody = jsonDecode(response.body);

        final data = responseBody['status'];

        return Right(data);
      } else {
        log("repository response is ${response.body}");
        return Left("${response.statusCode}: Something went wrong");
      }
    } catch (e) {
      log('Error Sending message: $e');
      return Left('Error Sending message: $e');
    }
  }

  //! Get All Messages
  Future<Either<String, MessagesModel>> getAllMessages(
      {required int chatRoomID}) async {
    print("token is ${StaticData.accessToken}");

    try {
      final response = await _apiHelper.getRequest(
        endpoint: "${ApiEndpoints.listMessages}/${chatRoomID}",
        // data: data,
        authToken: StaticData.accessToken,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseBody = jsonDecode(response.body);

        final data = responseBody['messages'];

        return Right(MessagesModel.fromJson(data));
      } else {
        log("repository response is ${response.body}");
        return Left("${response.statusCode}: Something went wrong");
      }
    } catch (e) {
      log('Error fetching message: $e');
      return Left('Error fetching message: $e');
    }
  }

  //! Delete a Messages
  Future<Either<String, String>> deleteMessage({
    required int messageId,
    required String type,
  }) async {
    print("token is ${StaticData.accessToken}");
    final data = {"type": type};
    try {
      final response = await _apiHelper.deleteRequest(
        endpoint: "${ApiEndpoints.deleteMessage}/${messageId}",
        data: data,
        authToken: StaticData.accessToken,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseBody = jsonDecode(response.body);

        final data = responseBody['message'];

        return Right(data);
      } else {
        log("repository response is ${response.body}");
        return Left("${response.statusCode}: Something went wrong");
      }
    } catch (e) {
      log('Error deleting message: $e');
      return Left('Error deleting message: $e');
    }
  }
}
