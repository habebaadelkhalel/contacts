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

  File? selectedImage;

  @override
  void initState() {
    super.initState();
    nameController.addListener(updateUi);
    emailController.addListener(updateUi);
    phoneController.addListener(updateUi);
  }

  void updateUi() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> pickImage() async {
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  void submitForm() {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    FocusScope.of(context).unfocus();

    final newContact = ContactModel(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      image: selectedImage,
    );

    widget.onAdd(newContact);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    nameController.removeListener(updateUi);
    emailController.removeListener(updateUi);
    phoneController.removeListener(updateUi);
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final keyboardSpace = MediaQuery.viewInsetsOf(context).bottom;

    final nameText =
    nameController.text.trim().isEmpty ? 'User Name' : nameController.text.trim();
    final emailText =
    emailController.text.trim().isEmpty ? 'example@email.com' : emailController.text.trim();
    final phoneText =
    phoneController.text.trim().isEmpty ? '+200000000000' : phoneController.text.trim();

    return Padding(
      padding: EdgeInsets.only(bottom: keyboardSpace),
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
                      onTap: pickImage,
                      child: Container(
                        width: 85,
                        height: 85,
                        decoration: BoxDecoration(
                          color: AppColors.LightBlue,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.Gold, width: 1.5),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: selectedImage != null
                            ? Image.file(selectedImage!, fit: BoxFit.cover)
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
                            nameText,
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
                            emailText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: AppColors.Gold, fontSize: 13),
                          ),
                          const Divider(color: AppColors.Gold, thickness: 0.6),
                          Text(
                            phoneText,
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
                  onFieldSubmitted: (_) => submitForm(),
                  validator: AppValidators.validatePhone,
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: submitForm,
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