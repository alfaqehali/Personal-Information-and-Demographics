import 'package:flutter/material.dart';

class FormDataModel {
  final String fullName;
  final String email;
  final String password;
  final String? phone;
  final String? age;
  final String? gender;
  final String? country;
  final DateTime? birthDate;
  final TimeOfDay? preferredTime;
  final double satisfactionRating;
  final double progressLevel;
  final RangeValues budgetRange;
  final bool subscribeNewsletter;
  final bool agreeTerms;

  const FormDataModel({
    required this.fullName,
    required this.email,
    required this.password,
    this.phone,
    this.age,
    this.gender,
    this.country,
    this.birthDate,
    this.preferredTime,
    this.satisfactionRating = 3.0,
    this.progressLevel = 50.0,
    this.budgetRange = const RangeValues(20, 80),
    this.subscribeNewsletter = false,
    this.agreeTerms = false,
  });

  FormDataModel copyWith({
    String? fullName,
    String? email,
    String? password,
    String? phone,
    String? age,
    String? gender,
    String? country,
    DateTime? birthDate,
    TimeOfDay? preferredTime,
    double? satisfactionRating,
    double? progressLevel,
    RangeValues? budgetRange,
    bool? subscribeNewsletter,
    bool? agreeTerms,
  }) {
    return FormDataModel(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      password: password ?? this.password,
      phone: phone ?? this.phone,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      country: country ?? this.country,
      birthDate: birthDate ?? this.birthDate,
      preferredTime: preferredTime ?? this.preferredTime,
      satisfactionRating: satisfactionRating ?? this.satisfactionRating,
      progressLevel: progressLevel ?? this.progressLevel,
      budgetRange: budgetRange ?? this.budgetRange,
      subscribeNewsletter: subscribeNewsletter ?? this.subscribeNewsletter,
      agreeTerms: agreeTerms ?? this.agreeTerms,
    );
  }
}