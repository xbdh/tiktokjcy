import 'package:flutter/material.dart';

class CreationView extends StatefulWidget {
  CreationView({Key? key}) : super(key: key);

  @override
  _CreationViewState createState() => _CreationViewState();
}

class _CreationViewState extends State<CreationView> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      cacheExtent: 2760,
      slivers: [
        SliverOverlapInjector(handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context)),
        SliverGrid.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 4.0,
            crossAxisSpacing: 4.0,
            childAspectRatio: 1.0,
          ),
          itemBuilder: (context, index) {
            return Container(
              color: const Color.fromARGB(255, 228, 93, 228),
              child: Center(
                child: Text('Item $index'),
              ),
            );
          },
        ),
      ],
    );
  }
}