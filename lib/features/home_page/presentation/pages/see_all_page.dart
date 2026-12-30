import 'package:flutter/material.dart';
import 'package:ur_comfort_app/common/size.dart';

class SeeAllPage extends StatefulWidget {
  final String title;
  final String type;
  static String name = "see_all_page";
  static String path = "/see_all_page";

  const SeeAllPage({super.key, required this.title,required this.type});

  @override
  State<SeeAllPage> createState() => _SeeAllPageState();
}

class _SeeAllPageState extends State<SeeAllPage> {
  @override
  void initState() {
    print(widget.type);
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.title,
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Theme.of(context).colorScheme.shadow,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: SizedBox(height: height(260), child: Container()),
          );
        },
      ),
    );
  }
}
