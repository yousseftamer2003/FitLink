import 'package:dio/dio.dart';
import 'package:fitlink_user/core/apis/base_api_response.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/features/chat/data/models/chat_models.dart';
import 'package:retrofit/retrofit.dart';

part 'chat_services.g.dart';

@RestApi()
abstract class ChatServices {
  factory ChatServices(Dio dio) = _ChatServices;

  @GET(ApiEndPoints.chatConversations)
  Future<BaseApiResponseMap> listConversations();

  @GET(ApiEndPoints.chatMessages)
  Future<BaseApiResponseMap> listMessages(
    @Path('conversation') String conversationId,
    @Query('page') int page,
  );

  @POST(ApiEndPoints.chatSend)
  Future<BaseApiResponseMap> sendMessage(@Body() SendChatMessageRequestModel body);

  @POST(ApiEndPoints.chatSend)
  @MultiPart()
  Future<BaseApiResponseMap> sendImage(@Body() FormData body);

  @POST(ApiEndPoints.chatRead)
  Future<BaseApiResponseMap> markRead(
    @Path('conversation') String conversationId,
  );

  @POST(ApiEndPoints.chatPin)
  Future<BaseApiResponseMap> pin(@Path('conversation') String conversationId);

  @DELETE(ApiEndPoints.chatPin)
  Future<BaseApiResponseMap> unpin(@Path('conversation') String conversationId);
}
