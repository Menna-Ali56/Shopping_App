import 'package:cartizy_app/feature/home/data/model/response/product_response_dto.dart';
import 'package:cartizy_app/feature/home/domain/entities/category_entity.dart';
import 'package:cartizy_app/feature/home/domain/entities/product_entity.dart';
import 'package:cartizy_app/feature/home/presentation/view_model/home_cubit.dart';
import 'package:cartizy_app/feature/home/presentation/widgets/product_item_widget.dart';
import 'package:cartizy_app/feature/home/presentation/widgets/tab_container_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:skeletonizer/skeletonizer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const String routeName = 'HomeScreen';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16),
          Text.rich(
            TextSpan(
              text: 'Hi !,\n',
              style: TextStyle(
                color: Color(0xff212121),
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
              children: [
                TextSpan(
                  text: 'Let’s start your shopping',
                  style: TextStyle(
                    color: Color(0xff212121),
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 15),
          //! getCategories
          BlocBuilder<HomeCubit, HomeState>(
            
            builder: (context, state) {
              if (state is HomeCategoryLoading) {
                return Skeletonizer(
                  child: TabContainerWidget(
                    categories: categoriesDumy,
                  ),
                );
              }

              return  TabContainerWidget(
                  categories: context.read<HomeCubit>().categories,
                );
            },
          ),

          BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeProductLoading) {
                return Expanded(
                    child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 30,
                      crossAxisSpacing: 20,
                      childAspectRatio: 163 / 283),
                  itemBuilder: (context, index) => Skeletonizer(
                    enabled: true,
                    child: ProductItemWidget(
                      product: ProductEntity(
                        id: 0,
                        title: '',
                        price: 0,
                        description: '',
                        category: const CategoryEntity(),
                        images: [],
                      ),
                    ),
                  ),
                  itemCount: 20,
                ));
              }
              if (state is HomeProductsSuccess) {
                return Expanded(
                    child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 30,
                      crossAxisSpacing: 20,
                      childAspectRatio: 163 / 283),
                  itemBuilder: (context, index) => ProductItemWidget(
                    product: context.read<HomeCubit>().products[index],
                  ),
                  itemCount: context.read<HomeCubit>().products.length,
                ));
              }
              return SizedBox.shrink();
            },
          )
        ],
      ),
    );
  }
}

List<CategoryEntity> categoriesDumy = [
  CategoryEntity(id: 1, name: "All"),
  CategoryEntity(id: 2, name: "Electronics"),
  CategoryEntity(id: 3, name: "Jewelery"),
  CategoryEntity(id: 1, name: "All"),
  CategoryEntity(id: 2, name: "Electronics"),
  CategoryEntity(id: 3, name: "Jewelery"),
];
