import 'package:flutter/material.dart';
import '../models/document_model.dart';

class DocumentCard extends StatelessWidget {
  final Document document;

  const DocumentCard({super.key, required this.document});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Image.asset(document.imageAsset),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(document.title, style: Theme.of(context).textTheme.titleMedium),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(document.description, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}
