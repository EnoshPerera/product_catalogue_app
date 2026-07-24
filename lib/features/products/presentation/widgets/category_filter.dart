import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../bloc/product_bloc.dart';

class CategoryFilter extends StatelessWidget {
  const CategoryFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      buildWhen: (previous, current) =>
          previous.products != current.products ||
          previous.selectedCategory != current.selectedCategory,
      builder: (context, state) {
        return SizedBox(
          height: 40.h,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            scrollDirection: Axis.horizontal,
            itemCount: state.categories.length,
            separatorBuilder: (_, _) => SizedBox(width: 8.w),
            itemBuilder: (context, index) {
              final category = state.categories[index];
              return ChoiceChip(
                label: Text(category),
                selected: state.selectedCategory == category,
                showCheckmark: false,
                onSelected: (_) => context.read<ProductBloc>().add(
                  ProductCategoryChanged(category),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
