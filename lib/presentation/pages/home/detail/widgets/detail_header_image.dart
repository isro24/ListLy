import 'dart:io';
import 'package:flutter/material.dart';
import 'package:listly/data/models/item_model.dart';
import '../utils/detail_helper.dart';

class DetailHeaderImage extends StatelessWidget {
  final ItemModel item;
  const DetailHeaderImage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (item.bannerImage != null && File(item.bannerImage!).existsSync())
            GestureDetector(
              onTap: () => showFullscreenImage(context, item.bannerImage!),
              child: Image.file(
                File(item.bannerImage!),
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                color: Colors.black12, 
                colorBlendMode: BlendMode.darken,
              ),
            )
          else
            Container(color: Colors.grey.shade200),
          if (item.image != null && File(item.image!).existsSync())
            Positioned(
              left: 16,
              bottom: 16,
              top: 16,
              width: 120,
              child: GestureDetector(
                onTap: () => showFullscreenImage(context, item.image!),
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, offset: Offset(-4, 0), blurRadius: 8),
                      BoxShadow(color: Colors.black26, offset: Offset(4, 0), blurRadius: 8),
                    ],
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.file(File(item.image!), fit: BoxFit.cover),
                  ),
                ),
              ),
            ),
          if ((item.bannerImage == null || !File(item.bannerImage!).existsSync()) &&
              (item.image == null || !File(item.image!).existsSync()))
            const Center(
              child: Icon(Icons.image_not_supported_outlined, color: Colors.grey, size: 48),
            ),
        ],
      ),
    );
  }
}