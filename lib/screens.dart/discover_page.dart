import 'package:flutter/material.dart';

import '../data/dummy_discover.dart';
import '../widget/widget.dart';

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DiscoverSection(title: "🏫 School Events", events: schoolEvents),
          SizedBox(height: 24),
          DiscoverSection(title: "🎓 Departmental Events", events: departmentalEvents),
          SizedBox(height: 24),
          DiscoverSection(title: "🎉 Social Events", events: socialEvents),
        ],
      ),
    );
  }
}