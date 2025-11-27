// lib/data/dummy_data.dart
import 'package:flutter/material.dart';
import 'package:meal_app/models/category.dart';
import 'package:meal_app/models/meal.dart';

// sample categories (same IDs used in meals)
const availableCategories = <Category>[
  Category(id: 'c1', title: 'Chicken Katsu', color: Colors.purple),
  Category(id: 'c2', title: 'Chicken Teriyaki', color: Colors.teal),
  Category(id: 'c3', title: 'Nasi Goreng', color: Colors.orange),
];

// sample meals
const dummyMeals = <Meal>[
  Meal(
    id: 'm1',
    title: 'Chicken Katsu',
    categories: ['c1'],
    duration: 25,
    imageUrl: 'https://images.unsplash.com/photo-1604908177525-44018e106a7b',
    complexity: Complexity.simple,
  ),
  Meal(
    id: 'm2',
    title: 'Chicken Teriyaki',
    categories: ['c2'],
    duration: 30,
    imageUrl: 'https://images.unsplash.com/photo-1608138273723-afaa1a9eaea5',
    complexity: Complexity.challenging,
  ),
  Meal(
    id: 'm3',
    title: 'Nasi Goreng Spesial',
    categories: ['c3'],
    duration: 20,
    imageUrl: 'https://images.unsplash.com/photo-1627308595229-7830a5c91f9f',
    complexity: Complexity.hard,
  ),
];
