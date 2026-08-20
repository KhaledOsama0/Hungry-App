import 'package:flutter/material.dart';
import 'package:hungry1/features/cubit/cubit.dart';

class ToppingItem extends StatelessWidget {
  final int index;
  final String image;
  final String type;

  const ToppingItem({super.key, required this.index, required this.image, required this.type});

  @override
  Widget build(BuildContext context) {
     

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 120,
          height: 110,
          decoration: BoxDecoration(
            color:Color.fromARGB(255, 82, 29, 3),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(children: []),
        ),
        Positioned(
          top: -40,
          left: -10,
          right: -10,
          child: SizedBox(
            width: 90,
            height: 100,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Image.asset(
                image,
                width: 20,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 28,
          right: 0,
          left: 0,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text(type, style: TextStyle(color: Colors.white)),
                Spacer(),
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: GestureDetector(
                      onTap: () =>
                          AppCubit.get(context).changeToppingAddedButton(index),
                      child: Icon(
                        AppCubit.get(context).toppingAdded[index]
                            ? Icons.check
                            : Icons.add,
                        size: 16,

                        color: Color(0xff3C2F2F),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
