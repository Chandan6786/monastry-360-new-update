import 'package:flutter/material.dart';
import 'package:myapp/models/monastery_model.dart';
import 'package:myapp/data/app_data.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];
  final List<Monastery> monasteries = AppData.monasteries;

  @override
  void initState() {
    super.initState();
    _addBotMessage(
        "Welcome to the Sikkim Monasteries chatbot! How can I help you?");
  }

  void _addBotMessage(String message) {
    setState(() {
      _messages.insert(0, {"sender": "bot", "text": message});
    });
  }

  void _addUserMessage(String message) {
    setState(() {
      _messages.insert(0, {"sender": "user", "text": message});
    });
    _getBotResponse(message);
  }

  void _getBotResponse(String message) {
    String response =
        "I'm sorry, I don't understand. Please ask me about Sikkim monasteries.";

    for (var monastery in monasteries) {
      if (message.toLowerCase().contains(monastery.name.toLowerCase())) {
        response =
            "${monastery.name}: ${monastery.description} It is famous for ${monastery.significance}.";
        break;
      }
    }

    if (message.toLowerCase().contains("hello")) {
      response = "Hello! How can I help you today?";
    } else if (message.toLowerCase().contains("monasteries")) {
      response =
          "There are several monasteries in Sikkim. Which one would you like to know about? Here are some options: Rumtek Monastery, Pemayangtse Monastery, and Tashiding Monastery.";
    }

    _addBotMessage(response);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sikkim Monasteries Chatbot'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true,
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Align(
                    alignment: _messages[index]['sender'] == 'user'
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: _messages[index]['sender'] == 'user'
                            ? Colors.blue[100]
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(_messages[index]['text']!),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Type your message...',
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    if (_controller.text.isNotEmpty) {
                      _addUserMessage(_controller.text);
                      _controller.clear();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
