import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../data/app_data.dart';
import '../widgets/document_card.dart';
import '../widgets/manuscript_card.dart';

class DigitalArchiveScreen extends StatelessWidget {
  const DigitalArchiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Digital Archive'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Manuscripts'),
              Tab(text: 'Documents'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildManuscriptsTab(context),
            _buildDocumentsTab(context),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Fluttertoast.showToast(
              msg: "Added Successfully",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _buildManuscriptsTab(BuildContext context) {
    return ListView.builder(
      itemCount: AppData.manuscripts.length,
      itemBuilder: (context, index) {
        return ManuscriptCard(manuscript: AppData.manuscripts[index]);
      },
    );
  }

  Widget _buildDocumentsTab(BuildContext context) {
    return ListView.builder(
      itemCount: AppData.documents.length,
      itemBuilder: (context, index) {
        return DocumentCard(document: AppData.documents[index]);
      },
    );
  }
}
