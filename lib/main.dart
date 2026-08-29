import 'package:flutter/material.dart';

void main() {
  runApp(const ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const ConversationListScreen(),
    );
  }
}

class Conversation {
  const Conversation({
    required this.name,
    required this.lastMessage,
    required this.messages,
  });

  final String name;
  final String lastMessage;
  final List<String> messages;
}

const _conversations = [
  Conversation(
    name: 'Nguyễn Văn A',
    lastMessage: 'Hẹn gặp lại nhé!',
    messages: [
      'Chào bạn!',
      'Bạn rảnh chiều nay không?',
      'Hẹn gặp lại nhé!',
    ],
  ),
  Conversation(
    name: 'Trần Thị B',
    lastMessage: 'Ok, cảm ơn bạn!',
    messages: [
      'Bạn đã nhận được tài liệu chưa?',
      'Rồi nhé, mình đã tải về.',
      'Ok, cảm ơn bạn!',
    ],
  ),
  Conversation(
    name: 'Lê Văn C',
    lastMessage: 'Mình sẽ gửi sau.',
    messages: [
      'Bài tập hôm nay khó quá.',
      'Bạn gửi mình file mẫu được không?',
      'Mình sẽ gửi sau.',
    ],
  ),
];

class ConversationListScreen extends StatelessWidget {
  const ConversationListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tin nhắn')),
      body: ListView.separated(
        itemCount: _conversations.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final conversation = _conversations[index];
          return ListTile(
            leading: CircleAvatar(child: Text(conversation.name[0])),
            title: Text(conversation.name),
            subtitle: Text(conversation.lastMessage),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ChatDetailScreen(conversation: conversation),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ChatDetailScreen extends StatelessWidget {
  const ChatDetailScreen({super.key, required this.conversation});

  final Conversation conversation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(conversation.name),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: conversation.messages.length,
        itemBuilder: (context, index) {
          return Align(
            alignment: index.isEven
                ? Alignment.centerLeft
                : Alignment.centerRight,
            child: Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: index.isEven
                    ? Colors.grey.shade200
                    : Colors.green.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(conversation.messages[index]),
            ),
          );
        },
      ),
    );
  }
}
