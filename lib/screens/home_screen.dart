import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../models/contact_model.dart';
import '../ui/add_user_screen.dart';
import '../utils/app_colors.dart';
import '../widgets/contact_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<ContactModel> _contacts = [];

  void _openAddSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddUserScreen(
        onAdd: (contact) {
          setState(() => _contacts.add(contact));
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final emptyAnimationWidth = (screenWidth * 0.55).clamp(160.0, 260.0);
    final titleFontSize = (screenWidth * 0.042).clamp(14.0, 18.0);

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
        onPressed: _openAddSheet,
        backgroundColor: AppColors.Gold,
        foregroundColor: AppColors.DarkBlue,
        child: const Icon(Icons.add),
      ),
      body: _contacts.isEmpty
          ? Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Lottie.asset(
                'assets/images/empty_list.json',
                width: emptyAnimationWidth,
              ),
              const SizedBox(height: 12),
              Text(
                'There is No Contacts Added Here',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.Gold,
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      )
          : LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 600 ? 3 : 2;
          return GridView.builder(
            padding: const EdgeInsets.all(14),
            itemCount: _contacts.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, index) {
              final contact = _contacts[index];
              return ContactCard(
                contact: contact,
                onDelete: () {
                  setState(() => _contacts.removeAt(index));
                },
              );
            },
          );
        },
      ),
    );
  }
}