import 'package:flutter/material.dart';
import '../constants.dart';

class SafeImage extends StatelessWidget {
  final String imagePath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final IconData fallbackIcon;
  final Color? fallbackBgColor;

  const SafeImage({
    super.key,
    required this.imagePath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallbackIcon = Icons.image_not_supported,
    this.fallbackBgColor,
  });

  @override
  Widget build(BuildContext context) {
    if (imagePath.isEmpty) {
      return _buildFallback();
    }

    if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
      return Image.network(
        imagePath,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => _buildFallback(),
      );
    }

    return Image.asset(
      imagePath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => _buildFallback(),
    );
  }

  Widget _buildFallback() {
    return Container(
      width: width,
      height: height,
      color: fallbackBgColor ?? AppColors.softMint.withOpacity(0.4),
      alignment: Alignment.center,
      child: Icon(
        fallbackIcon,
        color: AppColors.tealBlue,
        size: (height != null && height! > 40) ? height! * 0.4 : 24,
      ),
    );
  }
}

class SafeAvatar extends StatelessWidget {
  final String? imageUrl;
  final String name;
  final double radius;
  final Color? backgroundColor;

  const SafeAvatar({
    super.key,
    this.imageUrl,
    this.name = '',
    this.radius = 20,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final String initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      if (imageUrl!.startsWith('http://') || imageUrl!.startsWith('https://')) {
        return CircleAvatar(
          radius: radius,
          backgroundColor: backgroundColor ?? AppColors.softMint,
          foregroundImage: NetworkImage(imageUrl!),
          child: Text(
            initial,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.deepGray,
              fontSize: radius * 0.8,
            ),
          ),
        );
      } else {
        return CircleAvatar(
          radius: radius,
          backgroundColor: backgroundColor ?? AppColors.softMint,
          foregroundImage: AssetImage(imageUrl!),
          child: Text(
            initial,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.deepGray,
              fontSize: radius * 0.8,
            ),
          ),
        );
      }
    }

    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor ?? AppColors.softMint,
      child: Text(
        initial,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.deepGray,
          fontSize: radius * 0.8,
        ),
      ),
    );
  }
}
