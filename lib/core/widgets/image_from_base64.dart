import 'dart:convert';
import 'dart:typed_data'; // Might be needed explicitly for Uint8List
import 'package:flutter/material.dart';


Widget base64ToImage(String? base64String) {
  // 1. Handle Null or Empty String
  if (base64String == null || base64String.isEmpty) {
    return const Icon(Icons.broken_image, size: 50);
  }

  try {
    // Clean string (optional: remove prefixes or whitespace)
    String cleanString = base64String.contains(',')
        ? base64String.split(',').last
        : base64String;

    return Image.memory(
      base64Decode(cleanString.trim()),
      fit: BoxFit.cover,
      // 2. Handle Broken Image Data (Invalid Base64)
      errorBuilder: (context, error, stackTrace) {
        return const Icon(Icons.broken_image, size: 50);
      },
    );
  } catch (e) {
    // Catch immediate decoding errors
    return const Icon(Icons.broken_image, size: 50);
  }
}
