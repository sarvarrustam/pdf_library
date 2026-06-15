import 'package:flutter/material.dart';
import 'package:pdf_library/views/pdf_viewer/pdf_viewer_page.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/pdf_viewmodel.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PdfViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text("Search PDFs")),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (value) {
                context.read<PdfViewModel>().search(value);
              },
              decoration: const InputDecoration(
                hintText: "Search PDFs...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),

          Expanded(
            child: vm.filteredPdfs.isEmpty
                ? const Center(child: Text("No results"))
                : ListView.builder(
                    itemCount: vm.filteredPdfs.length,
                    itemBuilder: (context, index) {
                      final pdf = vm.filteredPdfs[index];

                      return ListTile(
                        leading: const Icon(Icons.picture_as_pdf),
                        title: Text(pdf.title),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PdfViewerPage(path: pdf.path),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
