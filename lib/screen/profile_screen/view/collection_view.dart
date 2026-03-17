import 'package:flutter/material.dart';

class CollectionView extends StatefulWidget {
  CollectionView({Key? key}) : super(key: key);

  @override
  _CollectionViewState createState() => _CollectionViewState();
}

class _CollectionViewState extends State<CollectionView> {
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
              color: const Color.fromARGB(255, 14, 158, 214),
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