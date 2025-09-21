import 'package:flutter/material.dart';
import 'package:sy_task/constants/widgets/custom_container.dart';

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({super.key});

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  final List<String> sampleImages = [
    "https://picsum.photos/id/1011/400/400",
    "https://picsum.photos/id/1012/400/400",
    "https://picsum.photos/id/1013/400/400",
    "https://picsum.photos/id/1015/400/400",
  ];

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          'Wishlists',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            customContainer(
              height: 180,
              bRadius: 20,
              width: width * 0.5,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemCount: sampleImages.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // 2x2 grid
                    mainAxisSpacing: 1,
                    crossAxisSpacing: 1,
                    childAspectRatio: 1, // makes perfect squares
                  ),
                  itemBuilder: (context, index) {
                    return Image.network(
                      height: 85,
                      width: width * 0.3,
                      sampleImages[index],
                      fit: BoxFit.cover, // fill each square
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Recently viewed",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Text("Today", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
