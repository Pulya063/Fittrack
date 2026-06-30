import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// AI Coach chat screen — full stub.
/// Uses pre-written responses to simulate a real AI assistant.
class AiCoachScreen extends StatefulWidget {
  const AiCoachScreen({super.key});

  @override
  State<AiCoachScreen> createState() => _AiCoachScreenState();
}

class _ChatMessage {
  final String text;
  final bool isUser;
  final DateTime time;

  _ChatMessage({required this.text, required this.isUser})
      : time = DateTime.now();
}

class _AiCoachScreenState extends State<AiCoachScreen>
    with SingleTickerProviderStateMixin {
  final List<_ChatMessage> _messages = [];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;
  late AnimationController _dotController;

  // Stub AI responses mapped to keywords
  static const _responses = {
    'план': '📅 Ось твій персональний план на тиждень:\n\n'
        '• **Пн** — Кардіо 30 хв + Прес\n'
        '• **Вт** — Силові: грудь + трицепс\n'
        '• **Ср** — Відпочинок / Розтяжка\n'
        '• **Чт** — Пробіжка 5 км\n'
        '• **Пт** — Спина + Біцепс\n'
        '• **Сб** — Функціональне тренування\n'
        '• **Нд** — Активний відпочинок\n\n'
        '💡 Починай поступово, збільшуй навантаження щотижня на 10%.',
    'аналіз': '📊 Аналіз твоїх тренувань за останній тиждень:\n\n'
        '• Проведено **3 тренування** (ціль: 4)\n'
        '• Загальна відстань: **12.4 км** 🏃\n'
        '• Спалено калорій: **1,240 ккал** 🔥\n'
        '• Середній темп: **5:48 хв/км**\n\n'
        '**Рекомендації:**\n'
        '1. Додай ще 1 тренування до норми\n'
        '2. Збільш інтенсивність у середу\n'
        '3. Не забувай про відновлення!',
    'порада': '💡 **Порада дня:**\n\n'
        'Найкращий час для кардіо — **вранці натщесерце**. '
        'Це прискорює спалення жирів на 20%.\n\n'
        'Також пам\'ятай: **гідратація** під час тренування критично важлива. '
        'Пий 500 мл води за годину до старту і по 150-200 мл кожні 20 хвилин.\n\n'
        '🎯 Маленькі звички = великі результати!',
    'харчування': '🥗 **Рекомендації з харчування:**\n\n'
        '• Білки: **1.6–2.2 г/кг** ваги тіла\n'
        '• Вуглеводи: **4–7 г/кг** (більше в тренувальні дні)\n'
        '• Жири: **0.8–1.2 г/кг**\n\n'
        '**До тренування (за 1-2 год):**\n'
        'Складні вуглеводи + трохи білку\n\n'
        '**Після тренування (до 45 хв):**\n'
        'Швидкі вуглеводи + сироватковий протеїн\n\n'
        '💊 Не забувай про мікроелементи: Mg, Zn, Vit D3!',
    'мотивація': '🔥 **Твоя доза мотивації:**\n\n'
        '"Рим не будувався за один день — але щодня щось будувалося."\n\n'
        'Кожне тренування, навіть легке — це крок вперед. '
        'Ти вже кращий за вчорашнього себе, просто відкривши цей застосунок! 💪\n\n'
        'Статистика: **87% людей**, які тренуються 3+ місяці, '
        'продовжують це робити протягом року. Ти на правильному шляху!',
    'відновлення': '😴 **Відновлення — ключ до прогресу:**\n\n'
        '• **Сон**: 7–9 годин. М\'язи ростуть під час сну!\n'
        '• **Розтяжка**: 10 хв після кожного тренування\n'
        '• **Масаж/ролик**: 2-3 рази на тиждень\n'
        '• **Холодний душ**: зменшує запалення на 30%\n'
        '• **Активний відпочинок**: легка прогулянка, йога\n\n'
        '⚠️ Перетренованість — реальна загроза. '
        'Слухай своє тіло!',
  };

  static const _defaultResponse =
      '🤖 Я розумію твій запит! Ось що можу порадити:\n\n'
      'Твоя послідовність та дисципліна — це вже 80% успіху. '
      'Решта — правильне тренування та харчування.\n\n'
      'Спробуй запитати мене про:\n'
      '• **план** тренувань\n'
      '• **аналіз** прогресу\n'
      '• **порада** дня\n'
      '• **харчування**\n'
      '• **мотивація**\n'
      '• **відновлення**';

  static const _quickReplies = [
    '📊 Аналіз тренувань',
    '💡 Порада дня',
    '📅 Скласти план',
    '🥗 Харчування',
    '🔥 Мотивація',
    '😴 Відновлення',
  ];

  @override
  void initState() {
    super.initState();
    _dotController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);

    // Welcome message
    Future.delayed(const Duration(milliseconds: 400), () {
      if (!mounted) return;
      _addAiMessage(
        '👋 Привіт! Я твій **AI-тренер FitTrack**.\n\n'
        'Я можу проаналізувати твої тренування, скласти план, '
        'дати пораду з харчування та мотивувати тебе на нові досягнення!\n\n'
        'Що тебе цікавить?',
      );
    });
  }

  @override
  void dispose() {
    _dotController.dispose();
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _addAiMessage(String text) {
    setState(() {
      _messages.add(_ChatMessage(text: text, isUser: false));
    });
    _scrollToBottom();
  }

  void _sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    _controller.clear();

    setState(() {
      _messages.add(_ChatMessage(text: text.trim(), isUser: true));
      _isTyping = true;
    });
    _scrollToBottom();

    // Find matching response
    final lowerText = text.toLowerCase();
    String response = _defaultResponse;
    for (final entry in _responses.entries) {
      if (lowerText.contains(entry.key)) {
        response = entry.value;
        break;
      }
    }

    // Simulate AI thinking delay
    await Future.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;

    setState(() => _isTyping = false);
    _addAiMessage(response);
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
        title: Row(
          children: [
            _AiAvatar(size: 36),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'FitTrack AI',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Онлайн · Завжди готовий',
                  style: TextStyle(fontSize: 11, color: Colors.greenAccent),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white54),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  backgroundColor: Theme.of(context).colorScheme.surface,
                  title: Text('Про AI Coach', style: Theme.of(context).textTheme.titleLarge),
                  content: Text(
                    'FitTrack AI Coach — персональний тренер на базі штучного інтелекту.\n\n'
                    '⚠️ Увага: зараз працює в режимі демо (заглушка). '
                    'У фінальній версії буде підключено реальну мовну модель.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('OK', style: TextStyle(color: Theme.of(context).colorScheme.primary)),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Messages list
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length) {
                  return _TypingIndicator(dotController: _dotController);
                }
                final msg = _messages[index];
                return _MessageBubble(message: msg);
              },
            ),
          ),

          // Quick replies
          if (_messages.length <= 2)
            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: _quickReplies.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) => ActionChip(
                  label: Text(
                    _quickReplies[i],
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  backgroundColor: Colors.white.withAlpha(15),
                  side: BorderSide(color: Colors.white.withAlpha(30)),
                  onPressed: () => _sendMessage(_quickReplies[i]),
                ),
              ),
            ),

          const SizedBox(height: 8),

          // Input bar
          Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              border: Border(
                top: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.1)),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(10),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white.withAlpha(20)),
                      ),
                      child: TextField(
                        controller: _controller,
                        style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
                        textCapitalization: TextCapitalization.sentences,
                        decoration: InputDecoration(
                          hintText: 'Запитай що-небудь...',
                          hintStyle: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5)),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        ),
                        onSubmitted: _sendMessage,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => _sendMessage(_controller.text),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Color(0xFF00B4D8), Color(0xFF0077B6)],
                        ),
                      ),
                      child: const Icon(Icons.send_rounded,
                          color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AiAvatar extends StatelessWidget {
  final double size;
  const _AiAvatar({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF00B4D8), Color(0xFF7B2FF7)],
        ),
      ),
      child: Icon(
        Icons.psychology_rounded,
        color: Theme.of(context).colorScheme.primary,
        size: size * 0.55,
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final _ChatMessage message;
  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isUser) ...[
            _AiAvatar(size: 30),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                gradient: isUser
                    ? LinearGradient(
                        colors: [
                          Theme.of(context).colorScheme.primary.withOpacity(0.8),
                          Theme.of(context).colorScheme.secondary.withOpacity(0.8)
                        ],
                      )
                    : null,
                color: isUser ? null : Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isUser ? 18 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 18),
                ),
                border: isUser
                    ? null
                    : Border.all(color: Theme.of(context).dividerColor.withOpacity(0.1)),
              ),
              child: _MarkdownText(text: message.text),
            ),
          ),
          if (isUser) const SizedBox(width: 8),
        ],
      ),
    );
  }
}

/// Simple markdown-lite renderer for bold text (**text**).
class _MarkdownText extends StatelessWidget {
  final String text;
  const _MarkdownText({required this.text});

  @override
  Widget build(BuildContext context) {
    final spans = <TextSpan>[];
    final boldRegex = RegExp(r'\*\*(.*?)\*\*');
    int last = 0;

    final textColor = Theme.of(context).colorScheme.onSurface;
    for (final match in boldRegex.allMatches(text)) {
      if (match.start > last) {
        spans.add(TextSpan(
          text: text.substring(last, match.start),
          style: TextStyle(color: textColor, fontSize: 14, height: 1.45),
        ));
      }
      spans.add(TextSpan(
        text: match.group(1),
        style: TextStyle(
          color: textColor,
          fontSize: 14,
          fontWeight: FontWeight.bold,
          height: 1.45,
        ),
      ));
      last = match.end;
    }
    if (last < text.length) {
      spans.add(TextSpan(
        text: text.substring(last),
        style: TextStyle(color: textColor, fontSize: 14, height: 1.45),
      ));
    }

    return RichText(text: TextSpan(children: spans));
  }
}

class _TypingIndicator extends StatelessWidget {
  final AnimationController dotController;
  const _TypingIndicator({required this.dotController});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          _AiAvatar(size: 30),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
                bottomRight: Radius.circular(18),
                bottomLeft: Radius.circular(4),
              ),
              border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.1)),
            ),
            child: AnimatedBuilder(
              animation: dotController,
              builder: (context, _) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(3, (i) {
                    final delay = i / 3;
                    final opacity =
                        ((dotController.value - delay).abs() < 0.5 ? 0.9 : 0.3)
                            .clamp(0.3, 0.9);
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context).colorScheme.secondary
                              .withAlpha((opacity * 255).toInt()),
                        ),
                      ),
                    );
                  }),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
