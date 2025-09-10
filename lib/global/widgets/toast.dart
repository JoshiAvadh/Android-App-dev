//toast.dart

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:doseup/config/theme.dart';

class ToastHelper {
  static void showToast(
      String message, {
        Toast length = Toast.LENGTH_SHORT,
        ToastGravity gravity = ToastGravity.BOTTOM,
        Color backgroundColor = AppTheme.secondaryBlue, // Default background color
        Color textColor = AppTheme.primaryBlue,         // Default text color
        double fontSize = 16.0,
        int durationInSeconds = 3,
      }) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: length,
      gravity: gravity,
      backgroundColor: backgroundColor,
      textColor: textColor,
      fontSize: fontSize,
      timeInSecForIosWeb: durationInSeconds,
    );
  }

  // Show success toast with accent green
  static void showSuccessToast(String message) {
    showToast(
      message,
      backgroundColor: AppTheme.accentGreen.withOpacity(0.1), // Light green background
      textColor: AppTheme.accentGreen,                        // Darker green text
    );
  }

  // Show error toast with error red
  static void showErrorToast(String message) {
    showToast(
      message,
      backgroundColor: AppTheme.errorRed.withOpacity(0.1), // Light red background
      textColor: AppTheme.errorRed,                          // Red text
      length: Toast.LENGTH_LONG,                             // Longer duration for errors
    );
  }

  // Show warning toast with warning orange
  static void showWarningToast(String message) {
    showToast(
      message,
      backgroundColor: AppTheme.warningOrange.withOpacity(0.1), // Light orange background
      textColor: AppTheme.warningOrange,                        // Orange text
    );
  }

  // Custom styled Toast with Overlock font
  static void showCustomStyledToast(
      BuildContext context,
      String message,
      Color backgroundColor,
      Color textColor,
      ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(
            fontFamily: 'Roboto',
            color: textColor,
            fontSize: 16,
          ),
        ),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
