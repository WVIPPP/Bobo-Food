import 'package:exam_git_project/model/fast_food_model.dart';

abstract class HomeState {}

class HomeInitialState extends HomeState {}
class HomeLoadingState extends HomeState {}
class HomeErrorState extends HomeState {}
class HomeSuccsessState extends HomeState {
  final FastFoodModel data;

  HomeSuccsessState({required this.data});
  
}