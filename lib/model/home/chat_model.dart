class MessageModel {
  String? senderId;
  String? reciverId;
  String? message;
  String? dateTime;

  MessageModel({this.dateTime, this.message, this.reciverId, this.senderId});

  MessageModel.fromJson(Map<String, dynamic> map) {
    senderId = map["senderId"];
    reciverId = map["reciverId"];
    message = map["message"];
    dateTime = map["dateTime"];
  }

  Map<String, dynamic> toJson() {
    return {
      "senderId": senderId,
      "reciverId": reciverId,
      "message": message,
      "dateTime": dateTime,
    };
  }
}
