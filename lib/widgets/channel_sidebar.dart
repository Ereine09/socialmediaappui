import 'package:flutter/material.dart';

class ChannelSidebar extends StatelessWidget {
  const ChannelSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      color: const Color(0xFF2F3136),
      child: Column(
        children: [
          _header("Flutter Developers"),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 8),
              children: [
                _item("welcome", isText: true, active: true),
                _item("announcements", isText: true),
                _item("general", isText: true),
                const SizedBox(height: 20),
                _item("Voice Channel", isText: false),
              ],
            ),
          ),
          _userStatus(),
        ],
      ),
    );
  }

  // --- ERROR FIXED HERE ---
  Widget _header(String name) {
    // Inalis ang decoration at border dito para iwas-error.
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.centerLeft,
      child: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white)),
    );
  }

  Widget _item(String name, {required bool isText, bool active = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: active ? Colors.white.withOpacity(0.05) : Colors.transparent,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          Icon(
            isText ? Icons.numbers : Icons.volume_up,
            size: 20,
            color: active ? Colors.white70 : Colors.grey,
          ),
          const SizedBox(width: 8),
          Text(
            name,
            style: TextStyle(
                color: active ? Colors.white : Colors.grey,
                fontWeight: active ? FontWeight.bold : FontWeight.normal
            ),
          ),
        ],
      ),
    );
  }

  Widget _userStatus() {
    return Container(
      padding: const EdgeInsets.all(8),
      color: const Color(0xFF292B2F),
      child: Row(
        children: [
          const CircleAvatar(backgroundColor: Colors.orange, radius: 16),
          const SizedBox(width: 8),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("User123", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                Text("#0001", style: TextStyle(fontSize: 10, color: Colors.grey)),
              ],
            ),
          ),
          Icon(Icons.mic, size: 20, color: Colors.grey[400]),
          const SizedBox(width: 8),
          Icon(Icons.settings, size: 20, color: Colors.grey[400]),
        ],
      ),
    );
  }
}
