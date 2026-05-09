import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  final String assetPath;
  final String initialTitle;
  final List<String> initialHashtags;
  final String initialPersonName;

  const DetailPage(
      {Key? key,
      required this.assetPath,
      required this.initialTitle,
      required this.initialHashtags,
      required this.initialPersonName})
      : super(key: key);

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late TextEditingController _titleController;
  late TextEditingController _hashtagsController;
  late TextEditingController _personController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle);
    _hashtagsController =
        TextEditingController(text: widget.initialHashtags.join(', '));
    _personController = TextEditingController(text: widget.initialPersonName);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _hashtagsController.dispose();
    _personController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Post')),
      body: Column(
        children: [
          Expanded(
            child: Image.asset(widget.assetPath,
                fit: BoxFit.contain, width: double.infinity),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                    controller: _titleController,
                    decoration: const InputDecoration(labelText: 'Title')),
                const SizedBox(height: 8),
                TextField(
                    controller: _hashtagsController,
                    decoration: const InputDecoration(
                        labelText: 'Hashtags (comma separated)')),
                const SizedBox(height: 8),
                TextField(
                    controller: _personController,
                    decoration:
                        const InputDecoration(labelText: 'Person name')),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    final title = _titleController.text.trim();
                    final hashtags = _hashtagsController.text
                        .split(',')
                        .map((s) => s.trim())
                        .where((s) => s.isNotEmpty)
                        .toList();
                    final personName = _personController.text.trim();
                    Navigator.of(context).pop({
                      'title': title,
                      'hashtags': hashtags,
                      'personName': personName
                    });
                  },
                  child: const Text('Save'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
