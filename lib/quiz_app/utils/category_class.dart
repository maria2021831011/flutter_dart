import 'package:flutter/material.dart';

class CategoryModel {
  final String name;
  final IconData icon;
  final List<QuestionModel> questions;

  CategoryModel({
    required this.name,
    required this.icon,
    required this.questions,
  });
}

class QuestionModel {
  final String question;
  final List<String> options;
  final int correctAnswer;

  QuestionModel({
    required this.question,
    required this.options,
    required this.correctAnswer,
  });
}
class AppData {
  static List<CategoryModel> categories = [
    CategoryModel(
      name: "General Knowledge",
      icon: Icons.public,
      questions: [
        QuestionModel(
          question: "What is the capital of Bangladesh?",
          options: [
            "Dhaka",
            "Chittagong",
            "Sylhet",
            "Barisal",
          ],
          correctAnswer: 0,
        ),
        QuestionModel(
          question: "What is the currency of Bangladesh?",
          options: [
            "Dollar",
            "Taka",
            "Pound",
            "Rupee",
          ],
          correctAnswer: 1,
        ),
      ],
    ),

    CategoryModel(
      name: "Science",
      icon: Icons.science,
      questions: [
        QuestionModel(
          question: "Which gas do plants absorb?",
          options: [
            "Oxygen",
            "Nitrogen",
            "Carbon Dioxide",
            "Hydrogen",
          ],
          correctAnswer: 2,
        ),
      ],
    ),

    CategoryModel(
      name: "Math",
      icon: Icons.calculate,
      questions: [],
    ),
  ];
}