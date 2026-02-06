import 'package:flutter/material.dart';

class ProfileContentModel {
  final String title;
  final String asset;
  final IconData? icon;
  final String? routeName;

  ProfileContentModel({
    required this.title,
    required this.asset,
    this.icon,
    this.routeName,
  });
}
