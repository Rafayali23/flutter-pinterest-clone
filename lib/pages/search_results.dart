import 'package:flutter/material.dart';
import '../data/audi_data.dart';
import 'detail_page.dart';

class SearchResults extends StatelessWidget {
  const SearchResults({Key? key, required this.query}) : super(key: key);
  final String query;

  @override
  Widget build(BuildContext context) {
    final lowered = query.toLowerCase();
    final results = AudiData.images.where((p) {
      final name = AudiData.names[p] ?? '';
      return name.toLowerCase().contains(lowered) ||
          p.toLowerCase().contains(lowered);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text('Search: $query')),
      body: results.isEmpty
          ? Center(child: Text('No results for "$query"'))
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.75,
              ),
              itemCount: results.length,
              itemBuilder: (context, i) {
                final asset = results[i];
                return InkWell(
                  onTap: () async {
                    final result = await Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (_) => DetailPage(
                                assetPath: asset,
                                initialTitle: AudiData.names[asset] ?? '',
                                initialHashtags: [],
                                initialPersonName:
                                    AudiData.names[asset] ?? '')));
                    if (result != null) Navigator.of(context).pop();
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                          child: Image.asset(asset,
                              fit: BoxFit.cover, width: double.infinity)),
                      const SizedBox(height: 6),
                      Text(AudiData.names[asset] ?? '',
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
