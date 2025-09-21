// ignore_for_file: override_on_non_overriding_member

class MessageModel {
  String messsageId;
  String chatId;
  Role role;
  StringBuffer message;
  List<String> imagesUrls;
  DateTime timeSent;
//constractor
  MessageModel({
    required this.chatId,
    required this.imagesUrls,
    required this.message,
    required this.messsageId,
    required this.role,
    required this.timeSent,
  });
  //toMap
  Map<String, dynamic> toMap() {
    return {
      'messageId': messsageId,
      'chatId': chatId,
      'role': role.index,
      'message': message.toString(),
      'imagesUrls': imagesUrls,
      'timeSent': timeSent.toIso8601String(),
    };
  }

  //from map
  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
        chatId: map['chatId'],
        imagesUrls: List<String>.from(map['imagesUrls']),
        message: StringBuffer(map['message']),
        messsageId: map['messageId'],
        role: Role.values[map['role']],
        timeSent: DateTime.parse(map['temeSent']));
  }
  MessageModel copyWith({
    String? messsageId,
    String? chatId,
    Role? role,
    StringBuffer? message,
    List<String>? imagesUrls,
    DateTime? timeSent,
  }) {
    return MessageModel(
        chatId: chatId ?? this.chatId,
        imagesUrls: imagesUrls ?? this.imagesUrls,
        message: message ?? this.message,
        messsageId: messsageId ?? this.messsageId,
        role: role ?? this.role,
        timeSent: timeSent ?? this.timeSent);
  }
  @override
  bool operator==(Object other){
  if(identical(this,other)) return true;
  return other is MessageModel && other.messsageId
   ==messsageId;}
   @override
   int get hashcode{
    return messsageId.hashCode;
   }
}

enum Role { user, assistant }
