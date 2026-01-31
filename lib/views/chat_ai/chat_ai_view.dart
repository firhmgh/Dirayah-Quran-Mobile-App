import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../widgets/ui/card.dart';
import '../../widgets/ui/input.dart';
import '../../widgets/custom_button.dart';

class ChatAiView extends StatefulWidget {
  final VoidCallback onBack;
  final void Function(String surah, int verse)? onOpenVerse;

  const ChatAiView({super.key, required this.onBack, this.onOpenVerse});

  @override
  State<ChatAiView> createState() => _ChatAiViewState();
}

class Message {
  final String text;
  final bool isUser;
  final List<Verse>? verses;

  Message({required this.text, required this.isUser, this.verses});
}

class Verse {
  final String surah;
  final int verse;
  final String arabic;
  final String translation;

  Verse({
    required this.surah,
    required this.verse,
    required this.arabic,
    required this.translation,
  });
}

class _ChatAiViewState extends State<ChatAiView> {
  final List<Message> _messages = [
    Message(
      text:
          'Assalamu\'alaikum! 🌙 Saya asisten Al-Qur\'an berbasis AI. Tanyakan apa saja tentang Al-Qur\'an, dan saya akan membantu menemukan ayat yang relevan.',
      isUser: false,
    ),
  ];

  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;

  final List<String> _sampleQuestions = [
    'Apa makna kesabaran dalam Al-Qur\'an?',
    'Bagaimana cara mendekatkan diri kepada Allah?',
    'Ayat tentang pentingnya ilmu',
  ];

  final Map<String, String> _mockResponses = {
    'kesabaran':
        'Al-Qur\'an mengajarkan bahwa kesabaran adalah kunci keberhasilan. Allah bersama orang-orang yang sabar (Al-Baqarah: 153). Berikut beberapa ayat tentang kesabaran:',
    'mendekatkan':
        'Untuk mendekatkan diri kepada Allah, Al-Qur\'an mengajarkan beberapa cara: sholat, dzikir, membaca Al-Qur\'an, dan berbuat kebaikan. Berikut ayat-ayat relevan:',
    'ilmu':
        'Ilmu adalah cahaya yang membedakan manusia. Allah meninggikan derajat orang-orang yang berilmu (Al-Mujadilah: 11). Berikut ayat-ayat tentang pentingnya ilmu:',
  };

  final List<Verse> _mockVerses = [
    Verse(
      surah: 'Al-Baqarah',
      verse: 155,
      arabic: 'وَلَنَبْلُوَنَّكُم بِشَيْءٍ مِّنَ الْخَوْفِ وَالْجُوعِ',
      translation: 'Dan Kami pasti akan menguji kamu dengan sedikit ketakutan, kelaparan...',
    ),
  ];

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage([String? text]) {
    final messageText = text ?? _inputController.text.trim();
    if (messageText.isEmpty) return;

    setState(() {
      _messages.add(Message(text: messageText, isUser: true));
      _inputController.clear();
      _isTyping = true;
    });

    _scrollToBottom();

    Future.delayed(const Duration(milliseconds: 1500), () {
      String response =
          'Maaf, saya tidak menemukan ayat yang relevan. Coba tanyakan dengan kata kunci yang berbeda.';
      List<Verse>? verses;

      _mockResponses.forEach((key, value) {
        if (messageText.toLowerCase().contains(key)) {
          response = value;
          verses = _mockVerses;
        }
      });

      setState(() {
        _messages.add(Message(text: response, isUser: false, verses: verses));
        _isTyping = false;
      });

      _scrollToBottom();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(child: _buildMessageList()),
          if (_messages.length == 1) _buildSampleQuestions(),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF009688), Color(0xFF00796B)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: widget.onBack,
            icon: const Icon(Icons.chevron_left, color: Colors.white),
          ),
          const SizedBox(width: 8),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Chatbot Qur\'ani',
                  style: TextStyle(color: Colors.white, fontSize: 18)),
              SizedBox(height: 2),
              Text('Tanya jawab seputar Al-Qur\'an',
                  style: TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),
          const Spacer(),
          if (_isTyping)
            Row(
              children: List.generate(
                3,
                (index) => Container(
                  width: 6,
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: const BoxDecoration(
                      color: Colors.white70, shape: BoxShape.circle),
                ).animate().fadeIn().then().fadeOut(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMessageList() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        final message = _messages[index];
        return Align(
          alignment:
              message.isUser ? Alignment.centerRight : Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: message.isUser
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: [
              if (!message.isUser) _buildAiLabel(),
              MessageBubble(message: message),
              if (message.verses != null)
                ...message.verses!.map((v) => VerseCard(
                      verse: v,
                      onTap: () =>
                          widget.onOpenVerse?.call(v.surah, v.verse),
                    )),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAiLabel() {
    return const Padding(
      padding: EdgeInsets.only(bottom: 4.0),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Color(0xFF009688),
            radius: 16,
            child: Icon(Icons.auto_awesome, size: 16, color: Colors.white),
          ),
          SizedBox(width: 6),
          Text('AI Dirayah',
              style: TextStyle(fontSize: 10, color: Color(0xFF6B7280))),
        ],
      ),
    );
  }

  Widget _buildSampleQuestions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: _sampleQuestions
            .map((q) => CustomButton(
                  onPressed: () => _sendMessage(q),
                  height: 36,
                  borderRadius: 12,
                  backgroundColor: const Color(0xFF009688),
                  child: Text(q, style: const TextStyle(fontSize: 12)),
                ))
            .toList(),
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border:
            Border(top: BorderSide(color: Theme.of(context).dividerColor)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Input(
              controller: _inputController,
              hintText: 'Tanyakan sesuatu...',
              onChanged: (_) => setState(() {}),
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            ),
          ),
          const SizedBox(width: 8),
          CustomButton(
            onPressed: _inputController.text.isEmpty || _isTyping
                ? null
                : () => _sendMessage(),
            height: 48,
            borderRadius: 12,
            child: const Icon(Icons.send, size: 20, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class MessageBubble extends StatelessWidget {
  final Message message;
  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: message.isUser ? const Color(0xFF009688) : Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Text(
        message.text,
        style: TextStyle(
          color: message.isUser ? Colors.white : Colors.grey[800],
          fontSize: 14,
        ),
      ),
    );
  }
}

class VerseCard extends StatelessWidget {
  final Verse verse;
  final VoidCallback? onTap;

  const VerseCard({super.key, required this.verse, this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${verse.surah}:${verse.verse}',
              style: const TextStyle(color: Color(0xFF009688), fontSize: 12)),
          const SizedBox(height: 4),
          Text(verse.arabic,
              style: const TextStyle(fontSize: 16, fontFamily: 'ScheherazadeNew')),
          const SizedBox(height: 4),
          Text(verse.translation,
              style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
          const SizedBox(height: 4),
          SizedBox(
            width: double.infinity,
            child: CustomButton(
              onPressed: onTap,
              height: 36,
              borderRadius: 12,
              backgroundColor: Colors.transparent,
              child: const Text('Baca Lengkap'),
            ),
          ),
        ],
      ),
    );
  }
}
