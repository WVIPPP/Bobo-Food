import 'package:exam_git_project/gen/assets.gen.dart';
import 'package:exam_git_project/model/fast_food_model.dart';
import 'package:exam_git_project/screens/deteail/home_detail.screen.dart';
import 'package:exam_git_project/screens/profile/profile_screen.dart';
import 'package:exam_git_project/screens/search_screen.dart/serach_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:exam_git_project/cubit/home_cubit.dart';
import 'package:exam_git_project/cubit/home_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeInitialState || state is HomeLoadingState) {
              return Center(child: CircularProgressIndicator());
            }

            if (state is HomeErrorState) {
              return Center(child: Text("Xatolik yuz berdi"));
            }

            if (state is HomeSuccsessState) {
              final FastFoodModel data = state.data;

              return SingleChildScrollView(
                scrollDirection: Axis.vertical,

                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Hi Daniel 👋",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 180),
                        InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=> ProfileScreen()));
                          },
                          child: CircleAvatar(
                            radius: 20,
                            backgroundImage: AssetImage('assets/images/Avatars.png'),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "What are you craving?",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),

                    SizedBox(height: 16),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  SearchScreen(foods: state.data.fastFoods),
                            ),
                          );
                        },
                        child: Row(
                          children: [
                            Icon(Icons.search, color: Colors.grey),
                            SizedBox(width: 10),
                            Text(
                              "Search food...",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    Container(
                      height: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        image: DecorationImage(
                          image: AssetImage(Assets.images.baner.path),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    Text(
                      "Popular Fast Food",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    SizedBox(height: 12),
                    Column(
                      children: [
                        GridView.builder(
                          physics: NeverScrollableScrollPhysics(),

                          shrinkWrap: true,
                          itemCount: state.data.fastFoods.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                mainAxisExtent: 300,
                                crossAxisSpacing: 20,
                                crossAxisCount: 2,
                              ),
                          itemBuilder: (context, index) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DetailScreen(
                                          name:
                                              state.data.fastFoods[index].name,
                                          calories: state
                                              .data
                                              .fastFoods[index]
                                              .calories,
                                          description: state
                                              .data
                                              .fastFoods[index]
                                              .description,
                                          image:
                                              state.data.fastFoods[index].image,
                                          price: state
                                              .data
                                              .fastFoods[index]
                                              .price
                                              .toDouble(),
                                          rating: state
                                              .data
                                              .fastFoods[index]
                                              .rating,
                                          item:
                                              state.data.fastFoods[index].image,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 206,
                                    width: 200,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      image: DecorationImage(
                                        image: NetworkImage(
                                          data.fastFoods[index].image,
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(state.data.fastFoods[index].name),
                                Text(
                                  "${state.data.fastFoods[index].price.toString()} so'm",
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.star, color: Colors.yellow),
                                    SizedBox(width: 3),
                                    Text(
                                      state.data.fastFoods[index].rating
                                          .toString(),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
