import 'package:api_client/api_client.dart';
import 'package:app_api/models.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChatsService(final ApiClient _client) {
  this {
    _client.registerType(ChatDto.fromJson);
  }

  Future<List<ChatDto>> getAllChats() async {
    await Future.delayed(const Duration(milliseconds: 800));

    final now = DateTime.now();

    return [
      ChatDto(
        id: 1,
        name: 'Olivia Bennett',
        lastMessage: 'Sounds good, see you at 6!',
        lastMessageAt: now.subtract(const Duration(minutes: 4)),
        unreadCount: 2,
        isOnline: true,
      ),
      ChatDto(
        id: 2,
        name: 'Design Team',
        lastMessage: 'Liam: pushed the new card mockups to Figma',
        lastMessageAt: now.subtract(const Duration(minutes: 37)),
        unreadCount: 12,
      ),
      ChatDto(
        id: 3,
        name: 'Noah Carter',
        lastMessage: 'Thanks for the review 🙌',
        lastMessageAt: now.subtract(const Duration(hours: 3)),
        isOnline: true,
      ),
      ChatDto(
        id: 4,
        name: 'Emma Wilson',
        lastMessage: 'Can you send me the build link?',
        lastMessageAt: now.subtract(const Duration(days: 1, hours: 2)),
      ),
      ChatDto(
        id: 5,
        name: 'Release Notes',
        lastMessage: 'v2.4.0 is live on both stores',
        lastMessageAt: now.subtract(const Duration(days: 4)),
      ),
      const ChatDto(id: 6, name: 'Sophia Martinez'),
    ];
  }

  Future<ChatDto> getChatById(int id) {
    return _client.getData<ChatDto>('/chats/$id');
  }
}
