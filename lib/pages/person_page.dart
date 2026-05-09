import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class PersonPage extends StatefulWidget {
  final String personName;
  final int personIndex; // 0..4

  const PersonPage(
      {Key? key, required this.personName, required this.personIndex})
      : super(key: key);

  @override
  State<PersonPage> createState() => _PersonPageState();
}

class _PersonPageState extends State<PersonPage> {
  List<String> _images = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  Future<void> _loadImages() async {
    final manifestContent = await rootBundle.loadString('AssetManifest.json');
    final Map<String, dynamic> manifestMap =
        json.decode(manifestContent) as Map<String, dynamic>;
    final allAssets = manifestMap.keys
        .where((String key) => key.startsWith('dataset/'))
        .toList();
    allAssets.sort();

    // Split assets into 5 groups for 5 people
    final int groups = 5;
    final int groupSize = (allAssets.length / groups).ceil();
    final start = widget.personIndex * groupSize;
    final end = (start + groupSize).clamp(0, allAssets.length);
    final imagesForPerson = allAssets.sublist(start, end);

    setState(() {
      _images = imagesForPerson;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.personName),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                ),
                itemCount: _images.length,
                itemBuilder: (context, index) {
                  final assetPath = _images[index];
                  return Column(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            assetPath,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(widget.personName,
                          style: const TextStyle(fontSize: 12)),
                    ],
                  );
                },
              ),
            ),
    );
  }
}
