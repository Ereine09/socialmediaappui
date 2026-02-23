import 'package:flutter/material.dart';

class ServerSidebar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onSelect;

  const ServerSidebar({super.key, required this.selectedIndex, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      color: const Color(0xFF202225),
      child: Column(
        children: [
          const SizedBox(height: 12),
          _buildServerIcon(Icons.discord, 0),
          const Divider(indent: 20, endIndent: 20, color: Colors.white24),
          _buildServerIcon(Icons.bolt, 1),
          _buildServerIcon(Icons.games, 2),
          _buildServerIcon(Icons.add, -1, isAction: true),
        ],
      ),
    );
  }

  Widget _buildServerIcon(IconData icon, int index, {bool isAction = false}) {
    bool isSelected = selectedIndex == index;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: GestureDetector(
        onTap: () => onSelect(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 48, width: 48,
          decoration: BoxDecoration(
            color: isAction ? const Color(0xFF3BA55D) : (isSelected ? const Color(0xFF5865F2) : const Color(0xFF36393F)),
            borderRadius: BorderRadius.circular(isSelected || isAction ? 16 : 24),
          ),
          child: Icon(icon, color: Colors.white),
        ),
      ),
    );
  }
}