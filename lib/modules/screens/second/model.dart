import 'package:flutter/material.dart';

class Category {
  final String label;
  final String imagePath;

  Category({required this.label, required this.imagePath});
}

class CreditCard {
  String? title;
  Color? cardBGColor;
  String? cardIcon;

  CreditCard({this.title,this.cardBGColor,this.cardIcon});
}