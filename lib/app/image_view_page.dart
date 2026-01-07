import 'package:bestdroid/app/core/core.dart';
import 'package:bestdroid/app/extensions/extension.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

class ImageViewPage extends StatelessWidget {
  const ImageViewPage({required this.images, super.key});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          SizedBox(height: 8),
          Text('برای بزرگنمایی، روی عکس دوبار کلیک کنید').bodySmall(color: Colors.red),
          PageView.builder(
            itemCount: images.length,
            scrollDirection: Axis.vertical,
            itemBuilder: (context, index) => PhotoView(
                minScale: PhotoViewComputedScale.contained,
                maxScale: PhotoViewComputedScale.covered * 4,
                backgroundDecoration: BoxDecoration(color: Colors.white),
                imageProvider: AssetImage(images[index])),
          ).expanded(),
        ],
      ),
    );
  }
}

class BackView extends StatelessWidget {
  const BackView({super.key, required this.title, required this.images});

  final String title;
  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title).bodySmall(),
      ),
      body: ImageViewPage(images: images),
    );
  }
}
