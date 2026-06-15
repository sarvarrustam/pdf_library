import 'package:flutter/material.dart';
import 'package:pdf_library/viewmodels/category_viewmodel.dart';
import 'package:pdf_library/viewmodels/pdf_viewmodel.dart';
import 'package:pdf_library/views/category/category_page.dart';
import 'package:pdf_library/views/pdf_viewer/pdf_viewer_page.dart';
import 'package:pdf_library/views/search/search_page.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CategoryViewModel>().loadCategories();
      context.read<PdfViewModel>().loadPdfs();
    });
  }

  @override
  Widget build(BuildContext context) {
    final categoryVm = context.watch<CategoryViewModel>();
    final pdfVm = context.watch<PdfViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My PDF Library"),
        centerTitle: true,
        elevation: 0,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final categories = context.read<CategoryViewModel>().categories;

          if (categories.isEmpty) return;

          showModalBottomSheet(
            context: context,
            builder: (_) {
              return ListView.builder(
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final c = categories[index];

                  return ListTile(
                    leading: const Icon(Icons.folder),
                    title: Text(c.name),
                    onTap: () async {
                      Navigator.pop(context);

                      await context.read<PdfViewModel>().importPdf(
                        categoryId: c.id,
                      );
                    },
                  );
                },
              );
            },
          );
        },
        child: const Icon(Icons.picture_as_pdf),
      ),

      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue, Colors.blueAccent],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Total PDFs",
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "${pdfVm.pdfs.length}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const Icon(Icons.picture_as_pdf, color: Colors.white, size: 40),
              ],
            ),
          ),
          // 🔍 SEARCH BAR
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: TextField(
              onChanged: (value) {
                context.read<PdfViewModel>().search(value);
              },
              decoration: InputDecoration(
                hintText: "Search PDFs...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 📁 CATEGORY SECTION TITLE
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Categories",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // 📁 CATEGORY LIST (horizontal)
          SizedBox(
            height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categoryVm.categories.length,
              itemBuilder: (context, index) {
                final c = categoryVm.categories[index];

                return Container(
                  width: 120,
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      colors: [Colors.purple.shade300, Colors.purple.shade600],
                    ),
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CategoryPage(categoryId: c.id),
                        ),
                      );
                    },
                    child: Center(
                      child: Text(
                        c.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          // 📄 PDF SECTION TITLE
          ListTile(
            leading: const Icon(Icons.all_inclusive),
            title: const Text("All PDFs"),
            onTap: () {
              context.read<PdfViewModel>().setCategory(null);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SearchPage()),
              );
            },
          ),
          const SizedBox(height: 10),

          // 📄 PDF LIST (grid style)
          Expanded(
            child: pdfVm.filteredPdfs.isEmpty
                ? const Center(child: Text("No PDFs found"))
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.9,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                    itemCount: pdfVm.filteredPdfs.length,
                    itemBuilder: (context, index) {
                      final pdf = pdfVm.filteredPdfs[index];

                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PdfViewerPage(path: pdf.path),
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.picture_as_pdf,
                                size: 40,
                                color: Colors.red,
                              ),
                              const SizedBox(height: 10),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Text(
                                  pdf.title,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
