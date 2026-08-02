import 'package:flutter/material.dart';
import 'dart:io';
import '../main.dart';
import '../models/contact.dart';

class ContactCard extends StatelessWidget {
  const ContactCard({super.key, required this.contact, required this.onDelete});

  final Contact contact;
  final VoidCallback onDelete;

  ImageProvider? get _image {
    
    if (contact.imagePath != null) {
      return FileImage(File(contact.imagePath!));
    }

    if (contact.assetImage != null) {
      return AssetImage(contact.assetImage!);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(10);
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 420),
      tween: Tween(begin: .94, end: 1),
      curve: Curves.easeOutBack,
      builder: (_, value, child) => Transform.scale(scale: value, child: child),
      child: ClipRRect(
        borderRadius: radius,
        child: Material(
          color: AppColors.cream,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 8,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _image == null
                        ? const ColoredBox(
                            color: Color(0xFF1E2B3D),
                            child: Center(
                              child: Icon(
                                Icons.person,
                                size: 62,
                                color: AppColors.cream,
                              ),
                            ),
                          )
                        : Image(image: _image!, fit: BoxFit.cover),
                    Positioned(
                      left: 7,
                      bottom: 7,
                      child: Container(
                        constraints: const BoxConstraints(maxWidth: 125),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.cream,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          contact.name,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.background,
                            fontWeight: FontWeight.w600,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(7, 7, 7, 6),
                  child: Column(
                    children: [
                      _Info(icon: Icons.email_rounded, text: contact.email),
                      const SizedBox(height: 4),
                      _Info(
                        icon: Icons.phone_in_talk_rounded,
                        text: contact.phone,
                      ),
                      const Spacer(),
                      SizedBox(
                        width: double.infinity,
                        height: 29,
                        child: FilledButton.icon(
                          onPressed: onDelete,
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.red,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          icon: const Icon(Icons.delete, size: 15),
                          label: const Text(
                            'Delete',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.background, size: 15),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.background,
              fontSize: 8.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}