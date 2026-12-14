import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: ChatPage()));

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _ctrl = TextEditingController();
  bool _open = true;
  final List<(bool, String)> _msgs = [
    (false, 'Hi! Welcome. Owners are busy right now, pick a menu option:\n1. Burgers & Fries\n2. Drinks\n3. Store Hours'),
  ];

  void _send() {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    final low = text.toLowerCase();
    final reply = low.contains('1') || low.contains('burger')
        ? 'Burgers & Fries:\n- Classic: ₱85\n- Cheese: ₱99\n- Fries: ₱50'
        : low.contains('2') || low.contains('drink')
            ? 'Drinks:\n- Iced Tea: ₱35\n- Soda: ₱40\n- Water: ₱20'
            : low.contains('3') || low.contains('hour')
                ? 'Open daily: 10:00 AM - 9:00 PM'
                : 'Type 1, 2, or 3 to view the menu.';

    setState(() {
      _msgs.add((true, text));
      _msgs.add((false, reply));
    });
    _ctrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0066D6);
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, title: const Text('Burger Menu')),
      drawer: Drawer(
        child: ListView(children: const [
          DrawerHeader(decoration: BoxDecoration(color: blue), child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 22))),
          ListTile(leading: Icon(Icons.chat), title: Text('Auto-Reply Bot')),
          ListTile(leading: Icon(Icons.fastfood), title: Text('Food List')),
        ]),
      ),
      body: Center(
        child: _open
            ? Container(
                width: 520,
                height: 430,
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: Column(children: [
                  Container(
                    height: 48,
                    alignment: Alignment.centerRight,
                    decoration: const BoxDecoration(color: blue, borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
                    child: IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: () => setState(() => _open = false)),
                  ),
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(14),
                      itemCount: _msgs.length,
                      itemBuilder: (_, i) {
                        final (isUser, text) = _msgs[i];
                        final bubble = Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isUser ? blue : const Color(0xFFE5E7EB),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(text, style: TextStyle(color: isUser ? Colors.white : Colors.black87)),
                        );
                        return isUser
                            ? Align(alignment: Alignment.centerRight, child: bubble)
                            : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                const CircleAvatar(radius: 16, backgroundColor: Color(0xFFD6E8FF), child: Icon(Icons.smart_toy, size: 18, color: blue)),
                                const SizedBox(width: 8),
                                Flexible(child: bubble),
                              ]);
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(children: [
                      Expanded(
                        child: TextField(
                          controller: _ctrl,
                          onSubmitted: (_) => _send(),
                          decoration: InputDecoration(
                            hintText: 'Type a message...',
                            filled: true,
                            fillColor: const Color(0xFFE5E7EB),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        decoration: BoxDecoration(color: blue, borderRadius: BorderRadius.circular(12)),
                        child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: _send),
                      ),
                    ]),
                  ),
                ]),
              )
            : const Text('Tap the blue button below to open chat'),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: blue,
        onPressed: () => setState(() => _open = !_open),
        child: const Icon(Icons.chat_bubble_outline, color: Colors.white),
      ),
    );
  }
}
