import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import '../models/contact_model.dart';
import '../utils/app_colors.dart';
import '../utils/app_validators.dart';
import '../widgets/custom_input_field.dart';

class AddUserScreen extends StatefulWidget {
  final void Function(ContactModel contact) onAdd;

  const AddUserScreen({
    super.key,
    required this.onAdd,
  });

  @override
  State<AddUserScreen> createState() => _AddUserScreenState();
}

class _AddUserScreenState extends State<AddUserScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final ImagePicker picker = ImagePicker();

  File? pickedImage;

  @override
  void initState() {
    super.initState();
    nameController.addListener(refreshPreview);
    emailController.addListener(refreshPreview);
    phoneController.addListener(refreshPreview);
  }

  void refreshPreview() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> chooseImage() async {
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() {
        pickedImage = File(file.path);
      });
    }
  }

  void saveContact() {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    FocusScope.of(context).unfocus();

    final contact = ContactModel(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      image: pickedImage,
    );

    widget.onAdd(contact);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    nameController.removeListener(refreshPreview);
    emailController.removeListener(refreshPreview);
    phoneController.removeListener(refreshPreview);
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomSpace = MediaQuery.viewInsetsOf(context).bottom;

    final currentName =
    nameController.text.trim().isEmpty ? 'User Name' : nameController.text.trim();
    final currentEmail =
    emailController.text.trim().isEmpty ? 'example@email.com' : emailController.text.trim();
    final currentPhone =
    phoneController.text.trim().isEmpty ? '+200000000000' : phoneController.text.trim();

    return Padding(
      padding: EdgeInsets.only(bottom: bottomSpace),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.DarkBlue,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: chooseImage,
                      child: Container(
                        width: 85,
                        height: 85,
                        decoration: BoxDecoration(
                          color: AppColors.LightBlue,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.Gold, width: 1.5),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: pickedImage != null
                            ? Image.file(pickedImage!, fit: BoxFit.cover)
                            : Lottie.asset(
                          'assets/images/image_picker.json',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.Gold,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Divider(color: AppColors.Gold, thickness: 0.6),
                          Text(
                            currentEmail,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: AppColors.Gold, fontSize: 13),
                          ),
                          const Divider(color: AppColors.Gold, thickness: 0.6),
                          Text(
                            currentPhone,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: AppColors.Gold, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                CustomInputField(
                  controller: nameController,
                  hintText: 'Enter User Name',
                  textInputAction: TextInputAction.next,
                  validator: AppValidators.validateName,
                ),
                const SizedBox(height: 12),
                CustomInputField(
                  controller: emailController,
                  hintText: 'Enter User Email',
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: AppValidators.validateEmail,
                ),
                const SizedBox(height: 12),
                CustomInputField(
                  controller: phoneController,
                  hintText: 'Enter User Phone',
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => saveContact(),
                  validator: AppValidators.validatePhone,
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: saveContact,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.Gold,
                      foregroundColor: AppColors.DarkBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Enter user',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}