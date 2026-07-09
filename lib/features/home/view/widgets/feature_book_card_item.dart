import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class FeatureBookCardItem extends StatelessWidget {
  const FeatureBookCardItem({
    super.key,
    this.isFirst = false,
    required this.height,
    required this.onTap,
    required this.image,
  });
  final bool isFirst;
  final double height;
  final VoidCallback onTap;
  final String image;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: image,
      fit: BoxFit.cover,
      width: MediaQuery.of(context).size.width / 2.5,
      errorWidget: (context, url, error) => Container(
        height: height,
        margin: EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Icon(Icons.broken_image_outlined, color: Colors.red),
        ),
      ),
      placeholder: (context, url) => Skeletonizer(
        enabled: true,
        child: Skeleton.shade(
          child: Container(
            height: height,
            margin: EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
      ),
      imageBuilder: (context, imageProvider) => GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          margin: EdgeInsets.symmetric(horizontal: 4),
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                height: height,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              Container(
                margin: EdgeInsets.all(8),
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Color.fromRGBO(255, 255, 255, 0.2),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Icon(Icons.play_arrow, size: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
