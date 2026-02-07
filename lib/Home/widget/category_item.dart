import 'package:flutter/material.dart';
import 'package:flutter_application_bloc/common/functions.dart';

class CategoryItem extends StatelessWidget {
  final String category;
  const CategoryItem({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(capitalizeEachWord(category), style: TextStyle(color: Colors.white),),
      ),
    );
  }
}
