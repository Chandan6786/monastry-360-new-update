import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../widgets/document_card.dart';

class DocumentScreen extends StatelessWidget {
  const DocumentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Documents'),
      ),
      body: ListView.builder(
        itemCount: AppData.documents.length,
        itemBuilder: (context, index) {
          return DocumentCard(document: AppData.documents[index]);
        },
      ),
    );
  }
}
