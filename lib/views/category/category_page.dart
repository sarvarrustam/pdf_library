import 'package:flutter/material.dart';
import 'package:pdf_library/views/pdf_viewer/pdf_viewer_page.dart';
import 'package:provider/provider.dart';

import '../../viewmodels/pdf_viewmodel.dart';

class CategoryPage extends StatefulWidget {
  final String categoryId;

  const CategoryPage({super.key, required this.categoryId});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<PdfViewModel>().setCategory(widget.categoryId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PdfViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text("Category PDFs")),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<PdfViewModel>().importPdf(categoryId: widget.categoryId);
        },
        child: const Icon(Icons.upload_file),
      ),

      body: vm.filteredPdfs.isEmpty
          ? const Center(child: Text("No PDFs"))
          : ListView.builder(
              itemCount: vm.filteredPdfs.length,
              itemBuilder: (context, index) {
                final pdf = vm.filteredPdfs[index];

                return ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PdfViewerPage(path: pdf.path),
                      ),
                    );
                  },
                  leading: const Icon(Icons.picture_as_pdf),
                  title: Text(pdf.title),
                  subtitle: Text(pdf.createdAt.toString()),
                );
              },
            ),
    );
  }
}
