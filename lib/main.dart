import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: .fromSeed(
            brightness: Brightness.dark,
            seedColor: Colors.deepPurple
        ),
      ),
      home: Home()
    );
  }
}

class Home extends StatefulWidget {
    const Home({super.key});
    
    @override
    State<StatefulWidget> createState() => HomeState();
}

class HomeState extends State<Home> {
    
    FilePickerPlatform picker = FilePickerPlatform.instance;
    PDFViewController? pdfController;

    int totalPages = 0;
    int currentPage = 0;

    bool isLoadFile = false;
    late String path;

    @override
    void initState() {
        super.initState();
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                title: Text("Vesper"),
                centerTitle: true,
                leading: 
                Center(
                    child:Text(
                        "$currentPage/$totalPages"
                    )
                ),
                actions: [
                    ElevatedButton(
                        onPressed: () async {
                            final file = await picker.pickFile(
                                type:FileType.custom,
                                allowedExtensions:['pdf'],
                            );
                            if (file == null) return;

                            final selectedPath = file.path;
                            if (selectedPath == null) return;

                            setState(() {
                                path = selectedPath;
                                isLoadFile = true;
                            });
                        }, 
                        child: Icon(Icons.file_open_rounded)
                    ),
                ],
            ),
            body: isLoadFile 
                ? PDFView(
                    filePath: path,
                    enableSwipe: true,
                    swipeHorizontal: false,
                    autoSpacing: true,
                    pageFling: true,
                    showScrollIndicators: true,
                    onViewCreated: (controller) {
                        pdfController = controller;
                    },

                    onRender: (pages) {
                        setState(() {
                            totalPages = pages ?? 0;
                        });
                    },
                    onPageChanged: (int? page, int? total) {
                        setState(() {
                            currentPage = page ?? 0;                          
                        });
                    },
                )
                :Center(
                    child: Text("Open file for watch"),
                ),
        );
    }
}
