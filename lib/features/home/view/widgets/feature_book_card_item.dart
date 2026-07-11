import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class FeatureBookCardItem extends StatelessWidget {
  const FeatureBookCardItem({
    super.key,
    this.isFirst = false,
    this.height,
    required this.onTap,
    required this.image,
    required this.width,
    this.canPlay = true,
  });
  final double width;
  final bool isFirst;
  final double? height;
  final VoidCallback onTap;
  final String? image;
  final bool canPlay;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CachedNetworkImage(
        imageUrl: image?? "unknown",
        height: isFirst || height == null ? height : height! - 20,
        width: width,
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
        imageBuilder: (context, imageProvider) => Container(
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
                    fit: BoxFit.fill,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              if (canPlay)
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
