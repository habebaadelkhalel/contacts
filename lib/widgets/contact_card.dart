import 'package:flutter/material.dart';
import '../models/contact_model.dart';
import '../utils/app_colors.dart';

class ContactCard extends StatelessWidget {
  final ContactModel contact;
  final VoidCallback onDelete;

  const ContactCard({
    super.key,
    required this.contact,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.Gold,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: contact.image != null
                ? ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                contact.image!,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            )
                : Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.LightBlue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.person,
                size: 42,
                color: AppColors.DarkBlue,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            contact.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.DarkBlue,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Text(
            contact.email,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.DarkBlue, fontSize: 12),
          ),
          Text(
            contact.phone,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.DarkBlue, fontSize: 12),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onDelete,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.Orange,
                foregroundColor: AppColors.White,
                padding: const EdgeInsets.symmetric(vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: const Icon(Icons.delete, size: 16),
              label: const Text('Delete'),
            ),
          ),
        ],
      ),
    );
  }
}