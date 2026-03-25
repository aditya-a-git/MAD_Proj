import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class RequestItemPage extends StatelessWidget {
  const RequestItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MyRequestItemPage();
  }
}

class MyRequestItemPage extends StatefulWidget {
  const MyRequestItemPage({super.key});

  @override
  State<MyRequestItemPage> createState() => _MyRequestItemPageState();
}

class _MyRequestItemPageState extends State<MyRequestItemPage> {
  final List<String> images = [
    "lib/assets/image.png",
    "lib/assets/download.jpg",
  ];

  PageController controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Item Details"), centerTitle: true),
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) {
                              return FullScreenImageViewer(
                                images: images,
                                initialIndex: idx,
                              );
                            },
                          ),
                        );
                      },
                      child: Image.asset(images[idx], fit: BoxFit.cover),
                    );
                  },
                ),
              ),
              SizedBox(height: 5),
              SmoothPageIndicator(
                controller: controller,
                count: 2,
                effect: WormEffect(
                  dotHeight: 8,
                  dotWidth: 8,
                  paintStyle: PaintingStyle.stroke,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Calculator",
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text("Rent: Rs.100 /hr", style: TextStyle(fontSize: 20)),
                SizedBox(height: 10),
                Text("Description:\n<description>"),
                SizedBox(height: 20),
                Text(
                  "Owner Details:",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text("Name: ABC\nDepartment: CSE\nPh no: 9876543210"),
              ],
            ),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ButtonStyle(
                          shape: WidgetStatePropertyAll(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                            ),
                          ),
                          minimumSize: WidgetStatePropertyAll(
                            Size(double.infinity, 40),
                          ),
                          backgroundColor: WidgetStateProperty.resolveWith((
                            states,
                          ) {
                            if (states.contains(WidgetState.pressed)) {
                              return const Color.fromARGB(255, 155, 48, 41);
                            }
                            return Colors.red;
                          }),
                          foregroundColor: WidgetStatePropertyAll(Colors.white),
                        ),

                        child: Text("Reject", style: TextStyle(fontSize: 16)),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ButtonStyle(
                          shape: WidgetStatePropertyAll(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                            ),
                          ),
                          minimumSize: WidgetStatePropertyAll(
                            Size(double.infinity, 40),
                          ),
                          backgroundColor: WidgetStateProperty.resolveWith((
                            states,
                          ) {
                            if (states.contains(WidgetState.pressed)) {
                              return const Color.fromARGB(255, 43, 95, 45);
                            }
                            return Colors.green;
                          }),
                          foregroundColor: WidgetStatePropertyAll(Colors.white),
                        ),

                        child: Text("Accept", style: TextStyle(fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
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
