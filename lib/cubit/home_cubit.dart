import 'dart:convert';

import 'package:exam_git_project/cubit/home_state.dart';
import 'package:exam_git_project/gen/assets.gen.dart';
import 'package:exam_git_project/model/fast_food_model.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState>{
  HomeCubit() : super(HomeInitialState()){
    getFastFoodData();
  }
  
  Future<void> getFastFoodData() async {
    try {
      await Future.delayed(Duration(seconds: 2));
      final result = await rootBundle.loadString(Assets.mock.mockData);
      final temp = json.decode(result);
      print("Decode va sucsses $temp");

      final data = FastFoodModel.fromJson(temp);
      emit(HomeSuccsessState(data: data));
    } catch (e) {
      emit(HomeErrorState());
    }
  }
}

class HomeSuccessState {
}
