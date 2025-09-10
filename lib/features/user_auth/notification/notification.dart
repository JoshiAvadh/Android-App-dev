//notification.dart

import 'package:doseup/config/theme.dart';
import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  NotificationPage({Key? key}) : super(key: key);

  final List<Map<String, String>> notifications = [
    {
      'title': 'Dolo 650 - Feeling Down? Let’s Pick You Up! 😄',
      'message': 'Dolo 650 is back to make your fever and body aches say "bye-bye"! 🩺💊 Get yours today, don’t let pain steal your day!',
      'image': 'assets/medicine1.png',
    },
    {
      'title': 'Forecox - The Secret Weapon Against Inflammation! 🔥',
      'message': 'Forecox is here to cool off your inflammation! 🔥 Now with 20% off. Get it before your joints start protesting again! 💪',
      'image': 'assets/medicine2.png',
    },
    {
      'title': 'Skudol - Muscular Pain? We’ve Got You Covered! 😎',
      'message': 'Skudol is your go-to for those muscle aches. 💪 Get 10% off today, so you can flex without the stress! 💥',
      'image': 'assets/medicine3.png',
    },
    {
      'title': 'Altraday - Joint Pain, Meet Your Match! 💥',
      'message': 'No more joint complaints! Altraday is 15% off! Say goodbye to those squeaky joints and hello to smooth moves! 🕺💃',
      'image': 'assets/medicine4.png',
    },
    {
      'title': 'Vitamins & Supplements - For Health, Not Just for Show! 💪',
      'message': 'Boost your immunity and your mood! Stock up on vitamins & supplements at 25% off! Don’t miss out on feeling fab every day! ✨',
      'image': 'assets/Vitamins.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.theme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Notifications',
          style: theme.textTheme.headlineMedium,
        ),
      ),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 3,
            shadowColor: AppTheme.neutralGray.withOpacity(0.3),
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  notification['image']!,
                  height: 50,
                  width: 50,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                notification['title']!,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: AppTheme.primaryBlue,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                notification['message']!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textDark,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
