import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_catagory/controller/add_food_catagory_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_item/controller/food_item_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class AllFoodListPage extends StatefulWidget {
  const AllFoodListPage({super.key});

  @override
  State<AllFoodListPage> createState() => _AllFoodListPageState();
}

class _AllFoodListPageState extends State<AllFoodListPage> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FoodItemController>(context);
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back)),
        title: Text('Food Lists'),
        centerTitle: true,
      ),
      body: Consumer2<FoodCatagoryController, FoodItemController>(
        builder: (context, provider, food, child) {
          return GridView.builder(
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 10.0,
              mainAxisSpacing: 2.0,
              childAspectRatio: 1.1,
            ),
            itemCount: provider.foodCategoryList.length,
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) {
              print(provider.foodCategoryList);

              final category = provider.foodCategoryList[index];
              final isSelected =
                  provider.selectedCategory == category.categoryName;

              return GestureDetector(
                onTap: () {
                  food.changeColorIndexOfFood(index, category.categoryName!);
                  food.changeFoodCategoryIndexFunction(category.id);

                  food.changeListWithIndexes();
                  context.pop();
                },
                child: Column(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        color: food.changeindex == index
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).colorScheme.surface,
                        shape: BoxShape.circle,
                        border: Border.all(
                          width: 1.5,
                          color: food.changeindex == index
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withOpacity(0.5),
                        ),
                      ),
                      child: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: "${category.image}",
                          height: double.infinity,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              height: double.infinity,
                              width: double.infinity,
                              color: Colors.grey[300],
                            ),
                          ),
                          errorWidget: (context, url, error) =>
                              Icon(Icons.error),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      category.categoryName!,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: food.changeindex == index
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
