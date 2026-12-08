import 'dart:io';
import 'package:contact_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

class UserImageView extends StatefulWidget {
  final File? selectedImage;
  final Function(File?) onImagePicked;

  const UserImageView({
    super.key,
    required this.selectedImage,
    required this.onImagePicked,
  });

  @override
  State<UserImageView> createState() => _UserImageViewState();
}

class _UserImageViewState extends State<UserImageView> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickFromGallery() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      widget.onImagePicked(File(picked.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final boxSize = (screenWidth * 0.32).clamp(105.0, 145.0);

    return GestureDetector(
      onTap: _pickFromGallery,
      child: Container(
        width: boxSize,
        height: boxSize,
        decoration: BoxDecoration(
          color: AppColors.DarkBlue,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.Gold, width: 1.5),
          image: widget.selectedImage != null
              ? DecorationImage(
            image: FileImage(widget.selectedImage!),
            fit: BoxFit.cover,
          )
              : null,
        ),
        padding: const EdgeInsets.all(8),
        child: widget.selectedImage == null
            ? Lottie.asset('assets/images/image_picker.json')
            : null,
      ),
    );
  }
}