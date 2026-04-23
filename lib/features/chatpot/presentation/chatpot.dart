import 'package:aiforme/features/chatpot/data/chatpot_service.dart';
import 'package:flutter/material.dart';

class chatpot extends StatefulWidget {
  @override
  _chatpotState createState() => _chatpotState();
}

class _chatpotState extends State<chatpot> {
  List<Map<String, String>> messages = [];
  TextEditingController controller = TextEditingController();

  void sendMessage(String text) async {
    if (text.isEmpty) return;

    setState(() {
      messages.add({"role": "user", "text": text});
    });

    String reply = await AIService.sendMessage(text);

    setState(() {
      messages.add({"role": "ai", "text": reply});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        shadowColor: Colors.grey,

        elevation: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: Color(0xFF2563EB),
              child: Icon(Icons.smart_toy_outlined, color: Colors.white),
            ),

            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "ChatBot",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Row(
                  children: [
                    TweenAnimationBuilder(
                      tween: Tween(begin: 0.8, end: 1.2),
                      duration: Duration(seconds: 1),
                      curve: Curves.easeInOut,
                      builder: (context, value, child) {
                        return Transform.scale(
                          scale: value as double,
                          child: child,
                        );
                      },
                      child: Icon(Icons.circle, size: 8, color: Colors.green),
                    ),

                    //Icon(Icons.circle, size: 8, color: Colors.green),
                    SizedBox(width: 4),
                    Text(
                      "Always active",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert, color: Colors.grey),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.blue.withOpacity(0.5),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D0D0D), Color(0xFF1A1A2E)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final msg = messages[index];
                  return msg["role"] == "user"
                      ? Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: UserBubble(text: msg["text"] ?? ""),
                        )
                      : Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: BotBubble(text: msg["text"] ?? ""),
                        );

                  // Align(
                  //   alignment: msg["role"] == "user"
                  //       ? Alignment.centerRight
                  //       : Alignment.centerLeft,
                  //   child:
                  //   Container(
                  //     margin: EdgeInsets.all(8),
                  //     padding: EdgeInsets.all(12),
                  //     decoration: BoxDecoration(
                  //       color: msg["role"] == "user"
                  //           ? Colors.blue
                  //           : Colors.grey[300],
                  //       borderRadius: BorderRadius.circular(12),
                  //     ),
                  //     child: Text(
                  //       msg["text"] ?? "",
                  //       style: TextStyle(
                  //         color: msg["role"] == "user"
                  //             ? Colors.white
                  //             : Colors.black,
                  //       ),
                  //     ),
                  //   ),
                  // );
                },
              ),
            ),
            ChatInputField(onSend: sendMessage),
          ],
        ),
      ),
    );
  }
}

class UserBubble extends StatelessWidget {
  final String text;
  const UserBubble({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Color(0xFF2563EB).withOpacity(0.3),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
          gradient: const LinearGradient(
            colors: [Color(0xFF3B82F6), Color.fromARGB(255, 29, 86, 209)],
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            bottomLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),

        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 15),
        ),
      ),
    );
  }
}

class BotBubble extends StatelessWidget {
  final String text;
  const BotBubble({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: Color(0xFF2563EB),
          child: const Icon(
            Icons.smart_toy_outlined,
            size: 19,
            color: Colors.white,
          ),
        ),

        const SizedBox(width: 8),
        Flexible(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              border: Border.all(color: Colors.white.withOpacity(0.05)),
            ),

            child: Text(
              text,
              style: const TextStyle(fontSize: 15, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}

class UserSuggestion extends StatelessWidget {
  final String text;
  const UserSuggestion({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.blue.shade50.withOpacity(0.5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.blue.shade100),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: Colors.blue.shade700,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

/// The specific Facility Result Card
class FacilityCard extends StatelessWidget {
  const FacilityCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 40),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50.withOpacity(0.3),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "BodyWorks on Nadwiślańska 12 street",
            style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "250 meters  •  30 zł/one entrance all day",
            style: TextStyle(color: Colors.black54, fontSize: 13),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildChip("Gym", Icons.fitness_center),
              const SizedBox(width: 8),
              _buildChip("SPA", Icons.spa_outlined),
              const SizedBox(width: 8),
              _buildChip("Pool", Icons.pool),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(width: 4),
          Icon(icon, size: 14, color: Colors.blue),
        ],
      ),
    );
  }
}

/// Bottom input field
class ChatInputField extends StatelessWidget {
  final Function(String) onSend;
  final TextEditingController controller = TextEditingController();

  ChatInputField({super.key, required this.onSend});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              style: const TextStyle(color: Colors.white),
              cursorColor: Colors.blue,

              decoration: InputDecoration(
                hintText: "Type a message...",
                hintStyle: const TextStyle(color: Colors.grey),

                filled: true,
                fillColor: Colors.grey.shade900,

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none, // مهم عشان نشيل الافتراضي
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(
                    color: Colors.grey.shade700,
                    width: 1.2,
                  ),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: const BorderSide(color: Colors.blue, width: 1.2),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(color: Colors.grey.shade700),
                ),
              ),
            ),
          ),
          SizedBox(width: 16),
          CircleAvatar(
            radius: 25,
            backgroundColor: Colors.black87,
            child: IconButton(
              icon: Icon(Icons.send, color: Colors.white),
              onPressed: () {
                onSend(controller.text);
                controller.clear();
              },
            ),
          ),
        ],
      ),
    );
  }
}
