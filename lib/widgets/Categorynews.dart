import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/Model/articalmodel.dart';

class Category extends StatelessWidget {
  final Articalmodel artical;
  const Category({
    super.key,
    required this.artical,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: artical.image != null && artical.image!.isNotEmpty
              ? CachedNetworkImage(
                  imageUrl: artical.image!,
                  placeholder: (context, url) =>
                      Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) =>
                      Icon(Icons.broken_image),
                )
              : Container(
                  height: 200,
                  width: double.infinity,
                  color: Colors.grey[300],
                  child: Icon(Icons.image_not_supported,
                      size: 40, color: Colors.grey[600]),
                ),
        ),
        SizedBox(
          height: 5,
        ),
        Text(
          artical.titel,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        SizedBox(
          height: 5,
        ),
        Text(
          artical.subtitel ?? '',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 12.5, color: Colors.grey),
        ),
        SizedBox(
          height: 5,
        ),
      ],
    );
  }
}
