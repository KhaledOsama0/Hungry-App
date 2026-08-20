import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/features/order_history/widgets/order_history_card.dart';


class OrderHistoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        toolbarHeight: 20,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
             OrderHistoryCard(),
             Gap(15),
             OrderHistoryCard(),
             Gap(15),
             OrderHistoryCard(),
             Gap(15),
             OrderHistoryCard(),
             Gap(15),
             OrderHistoryCard(),
             Gap(15),
             OrderHistoryCard(),
             Gap(80)
,            ],
          ),
        ),
      ),
    );
  }
}
