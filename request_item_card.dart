import 'package:flutter/material.dart';
import 'package:new_proj/request_item_page.dart';

class RequestItemCard extends StatelessWidget {
  const RequestItemCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return RequestItemPage();
          },
        ),
      ),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(6, 6, 6, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.all(Radius.circular(10)),
                  child: Image.asset(
                    "lib/assets/image.png",
                    fit: BoxFit.cover,
                    height: 100,
                    width: double.infinity,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Calculator",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text("Rent: Rs.100 /hr"),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return RequestItemPage();
                    },
                  ),
                ),
                isSemanticButton: false,
                style: ButtonStyle(
                  splashFactory: NoSplash.splashFactory,
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.all(
                        Radius.circular(10),
                      ),
                    ),
                  ),
                  minimumSize: WidgetStatePropertyAll(
                    Size(double.infinity, 30),
                  ),
                  backgroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.pressed)) {
                      return const Color.fromARGB(255, 68, 38, 121);
                    }
                    return Colors.deepPurple;
                  }),
                  foregroundColor: WidgetStatePropertyAll(Colors.white),
                ),
                child: Text("View Details"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
