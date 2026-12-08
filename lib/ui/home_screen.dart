import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../models/contact_model.dart';
import '../utils/app_colors.dart';
import '../widgets/contact_card.dart';
import 'add_user_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<ContactModel> contacts = [];

  void openAddSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddUserScreen(
        onAdd: (contact) {
          setState(() {
            contacts.add(contact);
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final gridCount = width >= 600 ? 3 : 2;

    return Scaffold(
      backgroundColor: AppColors.DarkBlue,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Image.asset(
          'assets/images/route_logo.png',
          height: 32,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: openAddSheet,
        backgroundColor: AppColors.Gold,
        foregroundColor: AppColors.DarkBlue,
        child: const Icon(Icons.add),
      ),
      body: contacts.isEmpty
          ? Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset(
              'assets/images/empty_list.json',
              width: 220,
            ),
            const SizedBox(height: 12),
            const Text(
              'There is No Contacts Added Here',
              style: TextStyle(
                color: AppColors.Gold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: contacts.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: gridCount,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.72,
        ),
        itemBuilder: (context, index) {
          return ContactCard(
            contact: contacts[index],
            onDelete: () {
              setState(() {
                contacts.removeAt(index);
              });
            },
          );
        },
      ),
    );
  }
}