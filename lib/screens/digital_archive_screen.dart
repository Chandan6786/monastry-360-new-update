import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../data/manuscript_data.dart';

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
        final manuscript = AppData.manuscripts[index];
        return Card(
          margin: const EdgeInsets.all(8.0),
          child: ListTile(
            leading: Image.asset(
              manuscript.imageAsset,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(manuscript.title),
            subtitle: Text(manuscript.description),
          ),
        );
      },
    );
  }

  Widget _buildDocumentsTab(BuildContext context) {
    return const Center(
      child: Text('Documents will be displayed here.'),
    );
  }
}
