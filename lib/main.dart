import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'navbarr.dart';
import 'pages/detail_page.dart';
import 'data/audi_data.dart';
// AssetManifest loading removed — using explicit list in pubspec.yaml

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Load dataset assets from AssetManifest.json, limit to 100 images
  List<String> _allImages = [];
  List<String> _pageImages = [];
  Map<String, String> _assignedNames = {}; // assetPath -> model name
  Map<String, String> _titles = {}; // assetPath -> title
  Map<String, List<String>> _hashtags = {}; // assetPath -> hashtags

  Set<String> _saved = {};
  int selectedTab = 0;

  static const int totalPages = 5;
  int currentPage = 0; // 0..4
  static const int maxImages = 100;
  static const int imagesPerPage = maxImages ~/ totalPages; // 20

  late List<bool> _imageHovered;

  @override
  void initState() {
    super.initState();
    // Explicit list of 100 dataset images (must match entries in pubspec.yaml)
    _allImages = AudiData.images;
    _assignedNames = Map.from(AudiData.names);
    _imageHovered = List<bool>.filled(_allImages.length, false);
    _updatePageImages();
  }

  Widget _buildTodayList() {
    final today = DateTime.now();
    final todays = _allImages.where((p) {
      final dt = AudiData.postedAt[p];
      if (dt == null) return false;
      return dt.year == today.year &&
          dt.month == today.month &&
          dt.day == today.day;
    }).toList();
    todays
        .sort((a, b) => AudiData.postedAt[b]!.compareTo(AudiData.postedAt[a]!));
    if (todays.isEmpty) return const Center(child: Text('No posts for today'));
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: todays.length,
      itemBuilder: (context, i) {
        final asset = todays[i];
        return ListTile(
          leading: Image.asset(asset, width: 80, fit: BoxFit.cover),
          title: Text(_assignedNames[asset] ?? ''),
          subtitle: Text('Posted at ${AudiData.postedAt[asset]!.hour}:00'),
          onTap: () async {
            final result = await Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => DetailPage(
                    assetPath: asset,
                    initialTitle: _titles[asset] ?? _basename(asset),
                    initialHashtags: _hashtags[asset] ?? [],
                    initialPersonName: _assignedNames[asset] ?? '')));
            if (result != null && result is Map<String, dynamic>) {
              setState(() {
                if (result['title'] != null)
                  _titles[asset] = result['title'] as String;
                if (result['hashtags'] != null)
                  _hashtags[asset] =
                      List<String>.from(result['hashtags'] as List);
                if (result['personName'] != null)
                  _assignedNames[asset] = result['personName'] as String;
              });
            }
          },
        );
      },
    );
  }

  void _updatePageImages() {
    final start = currentPage * imagesPerPage;
    final end = (start + imagesPerPage).clamp(0, _allImages.length);
    _pageImages = _allImages.sublist(start, end);
  }

  String _basename(String path) {
    return path.split('/').last;
  }

  @override
  Widget build(BuildContext context) {
    return new MaterialApp(
      title: 'Staggered Image Grid',
      theme: new ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      home: PinterestNavBar(
        selectedTab: selectedTab,
        onTab: (i) {
          setState(() {
            selectedTab = i;
          });
        },
        body: new Padding(
          padding: const EdgeInsets.only(top: 12.0),
          child: Column(
            children: [
              Expanded(
                child: selectedTab == 1
                    ? _buildTodayList()
                    : (_allImages.isEmpty
                        ? const Center(child: CircularProgressIndicator())
                        : GridView.builder(
                            padding: const EdgeInsets.all(8),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              mainAxisSpacing: 8,
                              crossAxisSpacing: 8,
                            ),
                            itemCount: _pageImages.length,
                            itemBuilder: (context, idx) {
                              final assetPath = _pageImages[idx];
                              final globalIndex =
                                  currentPage * imagesPerPage + idx;
                              return MouseRegion(
                                onEnter: (_) {
                                  setState(() {
                                    if (globalIndex < _imageHovered.length)
                                      _imageHovered[globalIndex] = true;
                                  });
                                },
                                onExit: (_) {
                                  setState(() {
                                    if (globalIndex < _imageHovered.length)
                                      _imageHovered[globalIndex] = false;
                                  });
                                },
                                child: GestureDetector(
                                  onTap: () async {
                                    final result = await Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (_) => DetailPage(
                                        assetPath: assetPath,
                                        initialTitle: _titles[assetPath] ??
                                            _basename(assetPath),
                                        initialHashtags:
                                            _hashtags[assetPath] ?? [],
                                        initialPersonName:
                                            _assignedNames[assetPath] ?? '',
                                      ),
                                    ));
                                    if (result != null &&
                                        result is Map<String, dynamic>) {
                                      setState(() {
                                        if (result['title'] != null)
                                          _titles[assetPath] =
                                              result['title'] as String;
                                        if (result['hashtags'] != null)
                                          _hashtags[assetPath] =
                                              List<String>.from(
                                                  result['hashtags'] as List);
                                        if (result['personName'] != null)
                                          _assignedNames[assetPath] =
                                              result['personName'] as String;
                                      });
                                    }
                                  },
                                  child: Stack(
                                    children: [
                                      Column(
                                        children: [
                                          Expanded(
                                            child: Card(
                                              clipBehavior: Clip.antiAlias,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(8)),
                                              child: Image.asset(assetPath,
                                                  fit: BoxFit.cover,
                                                  width: double.infinity),
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(_assignedNames[assetPath] ?? '',
                                              style: const TextStyle(
                                                  fontSize: 12)),
                                          if ((_titles[assetPath] ?? '')
                                              .isNotEmpty)
                                            Text(_titles[assetPath]!,
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.bold)),
                                        ],
                                      ),
                                      if (globalIndex < _imageHovered.length &&
                                          _imageHovered[globalIndex])
                                        Positioned(
                                          top: 8,
                                          right: 8,
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                                backgroundColor: Colors.red),
                                            onPressed: () {
                                              setState(() {
                                                if (_saved.contains(assetPath))
                                                  _saved.remove(assetPath);
                                                else
                                                  _saved.add(assetPath);
                                              });
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(SnackBar(
                                                      content: Text(_saved
                                                              .contains(
                                                                  assetPath)
                                                          ? 'Saved'
                                                          : 'Removed from saved')));
                                            },
                                            child: const Text('Save',
                                                style: TextStyle(
                                                    color: Colors.white)),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          )),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: currentPage > 0
                          ? () {
                              setState(() {
                                currentPage--;
                                _updatePageImages();
                              });
                            }
                          : null,
                      child: const Text('Previous'),
                    ),
                    Text('Page ${currentPage + 1} of $totalPages'),
                    ElevatedButton(
                      onPressed: (currentPage < totalPages - 1 &&
                              ((currentPage + 1) * imagesPerPage) <
                                  _allImages.length)
                          ? () {
                              setState(() {
                                currentPage++;
                                _updatePageImages();
                              });
                            }
                          : null,
                      child: const Text('Next'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Note: image tile UI is handled inline in the paginated grid above.
