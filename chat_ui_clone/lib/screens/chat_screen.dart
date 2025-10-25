import 'package:flutter/material.dart';
import '../models/message.dart';
import '../widgets/message_bubble.dart';
import '../widgets/chat_input.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Message> _messages = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadInitialMessages();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Tạo tin nhắn mẫu để demo
  void _loadInitialMessages() {
    final now = DateTime.now();
    _messages.addAll([
      Message(
        text: 'Chào bạn! 👋',
        isSentByMe: false,
        timestamp: now.subtract(const Duration(minutes: 30)),
        senderName: 'Minh',
      ),
      Message(
        text: 'Chào Minh! Bạn khỏe không?',
        isSentByMe: true,
        timestamp: now.subtract(const Duration(minutes: 29)),
      ),
      Message(
        text: 'Mình khỏe, cảm ơn bạn! Hôm nay bạn làm gì?',
        isSentByMe: false,
        timestamp: now.subtract(const Duration(minutes: 28)),
        senderName: 'Minh',
      ),
      Message(
        text: 'Mình đang học Flutter đây. Bạn có thể giúp mình không?',
        isSentByMe: true,
        timestamp: now.subtract(const Duration(minutes: 27)),
      ),
      Message(
        text: 'Được chứ! Bạn cần giúp gì?',
        isSentByMe: false,
        timestamp: now.subtract(const Duration(minutes: 26)),
        senderName: 'Minh',
      ),
      Message(
        text: 'Mình đang làm project Chat UI Clone, hơi khó 😅',
        isSentByMe: true,
        timestamp: now.subtract(const Duration(minutes: 25)),
      ),
      Message(
        text:
            'Đừng lo! Mình sẽ giúp bạn. UI chat thì chủ yếu dùng ListView và Container thôi.',
        isSentByMe: false,
        timestamp: now.subtract(const Duration(minutes: 24)),
        senderName: 'Minh',
      ),
    ]);
  }

  void _handleSendMessage(String text) {
    final newMessage = Message(
      text: text,
      isSentByMe: true,
      timestamp: DateTime.now(),
    );

    setState(() {
      _messages.add(newMessage);
    });

    // Scroll xuống tin nhắn mới nhất
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });

    // Giả lập phản hồi tự động
    Future.delayed(const Duration(seconds: 2), () {
      _simulateReply();
    });
  }

  void _simulateReply() {
    final replies = [
      'Được rồi! 👍',
      'Mình hiểu ý bạn rồi',
      'Ừ, có vẻ thú vị đấy!',
      'Cảm ơn bạn đã chia sẻ',
      'Mình sẽ thử xem sao',
    ];

    final randomReply = replies[DateTime.now().second % replies.length];

    setState(() {
      _messages.add(
        Message(
          text: randomReply,
          isSentByMe: false,
          timestamp: DateTime.now(),
          senderName: 'Minh',
        ),
      );
    });

    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // Quay lại màn hình trước
          },
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.white,
              radius: 18,
              child: Text(
                'M',
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Minh',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Đang hoạt động',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.videocam, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.phone, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Danh sách tin nhắn
          Expanded(
            child: Container(
              color: Colors.grey[50],
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(vertical: 10),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  return MessageBubble(message: _messages[index]);
                },
              ),
            ),
          ),

          // Ô nhập tin nhắn
          ChatInput(onSendMessage: _handleSendMessage),
        ],
      ),
    );
  }
}
