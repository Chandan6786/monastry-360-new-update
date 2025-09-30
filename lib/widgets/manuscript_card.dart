import 'package:flutter/material.dart';
import '../models/manuscript_model.dart';

class ManuscriptCard extends StatelessWidget {
  final Manuscript manuscript;

  const ManuscriptCard({super.key, required this.manuscript});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Image.asset(manuscript.imageAsset),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(manuscript.title, style: Theme.of(context).textTheme.titleMedium),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(manuscript.description, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}
