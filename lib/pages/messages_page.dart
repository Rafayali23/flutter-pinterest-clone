import 'package:flutter/material.dart';

class MessagesPage extends StatelessWidget {
  const MessagesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final convos = [
      {'name': 'John', 'last': 'Hey — are you coming?'},
      {'name': 'Alice', 'last': 'Loved your post!'},
      {'name': 'Seller', 'last': 'Price dropped to 25,000'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: ListView.separated(
        padding: const EdgeInsets.all(8),
        itemBuilder: (context, i) => ListTile(
          leading: CircleAvatar(child: Text(convos[i]['name']![0])),
          title: Text(convos[i]['name']!),
          subtitle: Text(convos[i]['last']!),
          onTap: () {
            // For now, show a simple chat placeholder
            Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => Scaffold(
                appBar: AppBar(title: Text(convos[i]['name']!)),
                body: Center(
                    child: Text('Conversation with ${convos[i]['name']}')),
              ),
            ));
          },
        ),
        separatorBuilder: (_, __) => const Divider(),
        itemCount: convos.length,
      ),
    );
  }
}
