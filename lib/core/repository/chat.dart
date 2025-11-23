
import 'package:instagram_app/core/web_services/chat.dart';

class ChatRepository {
  ChatWebService chatWebService;
  ChatRepository(this.chatWebService);

  Future sendMessage({required String userId, required String message}) async {
    await chatWebService.sendMessages(docUser: userId, message: message);
  }
   getAllUsers()async{
    return await chatWebService.getAllUsers();
  }

  getMessage({
    required String userId,
  }){
    return chatWebService.getMessages(
      userId: userId,
    );
  }
}
