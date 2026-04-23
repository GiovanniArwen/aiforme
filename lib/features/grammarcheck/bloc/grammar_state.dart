import 'dart:io';

abstract class GrammarState {}

class GrammarInitial extends GrammarState {}

class GrammarLoading extends GrammarState {}

class GrammarLoaded extends GrammarState {
    final String text, result;

  GrammarLoaded({required this.text, required this.result});

}