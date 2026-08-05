import 'package:flutter/material.dart';
import 'package:lectureforge/constants/colors.dart';
import 'package:lectureforge/constants/navbarlist.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final double itemWidth = width / navbarItems.length;
        return Container(
          height: 60,
          decoration: BoxDecoration(
            color: AppColors.darkBlue.withValues(alpha: .7),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: AppColors.muted.withValues(alpha: .5),
              width: 1,
            ),
          ),
          child: Stack(
            children: [
              AnimatedPositioned(
                duration: Duration(milliseconds: 350),
                curve: Curves.easeInOut,
                left: selectedIndex * itemWidth + 6,
                top: 1,
                bottom: 1,
                child: Container(
                  width: itemWidth - 12,
                  height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(19),
                    color: AppColors.blue,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(navbarItems.length, (index) {
                  final selected = index == selectedIndex;
                  return Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(30),
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                        navbarItems[index].onPressed(context);
                      },
                      child: SizedBox(
                        height: 60,
                        child: Center(
                          child: AnimatedScale(
                            duration: Duration(milliseconds: 200),
                            scale: selected ? 1.2 : 1.0,
                            child: Icon(
                              navbarItems[index].icon,
                              color: selected
                                  ? AppColors.elevated
                                  : AppColors.muted,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }
}
