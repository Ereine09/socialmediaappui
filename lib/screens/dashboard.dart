import 'package:flutter/material.dart';
import '../widgets/server_sidebar.dart';
import '../widgets/channel_sidebar.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedServer = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          ServerSidebar(
            selectedIndex: _selectedServer,
            onSelect: (index) => setState(() => _selectedServer = index),
          ),
          const ChannelSidebar(),
          Expanded(
            child: Container(
              color: const Color(0xFF36393F),
              child: const Center(child: Text("Chat Area Content Here")),
            ),
          ),
        ],
      ),
    );
  }
}