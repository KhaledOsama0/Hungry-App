import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/features/cubit/cubit.dart';
import 'package:hungry1/features/cubit/states.dart';
import 'package:hungry1/features/home/widgets/card_item.dart';
import 'package:hungry1/features/home/widgets/category_item.dart';
import 'package:hungry1/features/home/widgets/home_search.dart';
import 'package:hungry1/features/home/widgets/home_header.dart';

// ignore: must_be_immutable
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) => {},
      builder: (context, state) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Padding(
            padding: const EdgeInsets.all(15.0),
            child: CustomScrollView(
              shrinkWrap: true,
              slivers: [
                SliverAppBar(
                  pinned: true,
                  backgroundColor: Colors.white,
                  toolbarHeight: 200,
                  elevation: 0,
                  scrolledUnderElevation: 0,
                  flexibleSpace: Padding(
                    padding: const EdgeInsets.only(
                      top: 33.0,
                      right: 10,
                      left: 10,
                    ),
                    child: Column(
                      children: [HomeHeader(), Gap(10), HomeSearch()],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Column(children: [CategoryItem(), Gap(15)]),
                ),

                SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => CardItem(index: index),
                    childCount: 10,
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.68,
                  ),
                ),
                SliverToBoxAdapter(child: Gap(100)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
