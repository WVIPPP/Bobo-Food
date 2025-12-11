import 'package:exam_git_project/screens/deteail/home_detail.screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SearchScreen extends StatefulWidget {
  final List foods; 

  const SearchScreen({super.key, required this.foods});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List filtered = [];

  @override
  void initState() {
    super.initState();
    filtered = widget.foods; 
  }

  void searchFood(String query) {
    final result = widget.foods.where((food) {
      final name = food.name.toLowerCase();
      final input = query.toLowerCase();
      return name.contains(input);     
    }).toList();

    setState(() {
      filtered = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Food"),
      ),

      body: Column(
        children: [

    
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: searchFood,
              decoration: InputDecoration(
                hintText: "Search...",
                hintStyle: GoogleFonts.poppins(),
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

         
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Text(
                      "Hech narsa topilmadi",
                      style: GoogleFonts.poppins(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];

                      return InkWell(
                        onTap: (){

                        },
                        child: ListTile(
                          leading: Image.network(
                            item.image,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                          title: Text(item.name),
                          subtitle: Text("${item.price} so'm"),
                          onTap: () {
                            
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
