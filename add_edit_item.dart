import "package:flutter/material.dart";

class AddEdit extends StatelessWidget {
  const AddEdit({super.key});

  @override
  Widget build(BuildContext context) {
    return MyAddEdit();
  }
}

class MyAddEdit extends StatefulWidget {
  const MyAddEdit({super.key});

  @override
  State<MyAddEdit> createState() => _MyAddEditState();
}

class _MyAddEditState extends State<MyAddEdit> {
  PageController controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Item"), centerTitle: true),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              SizedBox(
                height: 250,
                child: PageView.builder(
                  controller: controller,
                  itemCount: 2,
                  itemBuilder: (context, idx) {
                    return InkWell(
                      onTap: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (_) {
                        //       return FullScreenImageViewer(
                        //         images: images,
                        //         initialIndex: idx,
                        //       );
                        //     },
                        //   ),
                        // );
                      },
                      child: Image.asset("lib/assets/add.jpg", fit: BoxFit.contain),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class FullScreenImageViewer extends StatefulWidget {
  final List<String> images;
  final int initialIndex;

  const FullScreenImageViewer({
    super.key,
    required this.images,
    required this.initialIndex,
  });

  @override
  State<FullScreenImageViewer> createState() => _FullScreenImageViewerState();
}

class _FullScreenImageViewerState extends State<FullScreenImageViewer> {
  late PageController controller;

  @override
  void initState() {
    super.initState();
    controller = PageController(initialPage: widget.initialIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: IconThemeData(color: Colors.white),
      ),

      body: PageView.builder(
        controller: controller,
        itemCount: widget.images.length,
        itemBuilder: (context, index) {
          return InteractiveViewer(
            child: Center(child: Image.asset(widget.images[index])),
          );
        },
      ),
    );
  }
}
