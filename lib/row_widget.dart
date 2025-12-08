import 'package:flutter/material.dart';
import 'routes/app_routes.dart';

class RowWidget extends StatelessWidget {
  const RowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Row Widget"),
        leading: const Icon(Icons.view_stream),
      ),

      body: Center(
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // ITEM A
            Column(
              children: [
                Icon(Icons.home, size: 40, color: Colors.green),
                SizedBox(height: 10),
                Text("A"),
              ],
            ),

            SizedBox(width: 40),

            // ITEM B
            Column(
              children: [
                Icon(Icons.person, size: 40, color: Colors.blue),
                SizedBox(height: 10),
                Text("B"),
              ],
            ),

            SizedBox(width: 40),

            // ITEM C
            Column(
              children: [
                Icon(Icons.settings, size: 40, color: Colors.orange),
                SizedBox(height: 10),
                Text("C"),
              ],
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.column);
        },
        child: const Icon(Icons.swap_vert),
      ),
    );
  }
}
