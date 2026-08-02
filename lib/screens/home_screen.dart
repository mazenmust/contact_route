import 'package:flutter/material.dart';
import '../main.dart';
import '../models/contact.dart';
import '../widgets/add_contact_sheet.dart';
import '../widgets/contact_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/route_logo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Contact> _contacts = [];

  void _openAddSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (_) => AddContactSheet(
        onAdd: (contact) => setState(() => _contacts.add(contact)),
      ),
    );
  }

  void _deleteAt(int index) {
    setState(() => _contacts.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const RouteLogo(),
              const SizedBox(height: 8),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 320),
                  child: _contacts.isEmpty
                      ? const EmptyState(key: ValueKey('empty'))
                      : GridView.builder(
                          key: const ValueKey('grid'),
                          padding: const EdgeInsets.only(top: 2, bottom: 78),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: .67,
                          ),
                          itemCount: _contacts.length,
                          itemBuilder: (_, index) => ContactCard(
                            contact: _contacts[index],
                            onDelete: () => _deleteAt(index),
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_contacts.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: FloatingActionButton.small(
                heroTag: 'delete_last',
                onPressed: () => _deleteAt(_contacts.length - 1),
                backgroundColor: AppColors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.delete),
              ),
            ),
          FloatingActionButton.small(
            heroTag: 'add',
            onPressed: _openAddSheet,
            backgroundColor: AppColors.cream,
            foregroundColor: AppColors.background,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
