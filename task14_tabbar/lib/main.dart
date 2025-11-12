import 'package:flutter/material.dart';

void main() => runApp(const TabBarApp());

class TabBarApp extends StatelessWidget {
  const TabBarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TabsRoot(),
    );
  }
}

class TabsRoot extends StatelessWidget {
  const TabsRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, // Only Chats and Status
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: AppBar(
          backgroundColor: Colors.indigo,
          title: const Text(
            'My Messenger',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            labelStyle: TextStyle(fontWeight: FontWeight.bold),
            tabs: [
              Tab(icon: Icon(Icons.chat_bubble_outline), text: 'Chats'),
              Tab(icon: Icon(Icons.auto_awesome), text: 'Status'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ChatsTab(),
            StatusTab(),
          ],
        ),
      ),
    );
  }
}

class ChatsTab extends StatelessWidget {
  const ChatsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final chats = [
      {'name': 'Pranati', 'msg': 'Hey! How are you?', 'time': '9:15 AM'},
      {'name': 'Ishwari', 'msg': 'Let’s meet tomorrow.', 'time': '8:42 AM'},
      {'name': 'Divyam', 'msg': 'Got the files?', 'time': 'Yesterday'},
      {'name': 'Palve', 'msg': 'Thanks for your help!', 'time': 'Mon'},
    ];

    return ListView.separated(
      itemCount: chats.length,
      separatorBuilder: (_, __) => const Divider(height: 0),
      itemBuilder: (context, i) {
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.indigo.shade400,
            child: Text(
              chats[i]['name']![0],
              style: const TextStyle(color: Colors.white),
            ),
          ),
          title: Text(chats[i]['name']!),
          subtitle: Text(chats[i]['msg']!),
          trailing: Text(
            chats[i]['time']!,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
        );
      },
    );
  }
}

class StatusTab extends StatelessWidget {
  const StatusTab({super.key});

  @override
  Widget build(BuildContext context) {
    final statuses = [
      {'name': 'Vaibhavi', 'time': 'Today, 10:00 AM'},
      {'name': 'Dikshant', 'time': 'Yesterday, 7:30 PM'},
      {'name': 'Shivam', 'time': 'Yesterday, 5:20 PM'},
      {'name': 'Ashlen', 'time': 'Yesterday, 8:00 PM'},

    ];

    return ListView(
      children: [
        ListTile(
          leading: Stack(
            alignment: Alignment.bottomRight,
            children: [
              const CircleAvatar(
                radius: 25,
                backgroundColor: Colors.indigo,
                child: Icon(Icons.person, color: Colors.white),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.green,
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 18),
                ),
              ),
            ],
          ),
          title: const Text('My Status'),
          subtitle: const Text('Tap to add status update'),
        ),
        const Divider(),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Recent updates',
            style: TextStyle(
              color: Colors.grey.shade700,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...statuses.map((s) => ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.indigo.shade300,
                child: Text(
                  s['name']![0],
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(s['name']!),
              subtitle: Text(s['time']!),
            )),
      ],
    );
  }
}
