import 'package:flutter/material.dart';
import 'package:youtubee/mode.dart';


class Video extends StatefulWidget {
  String a;
  String text;
  String text1;
  String text2;
  String text3;

  Video({super.key,required this.a,required this.text,required this.text1,required this.text2,required this.text3});

  @override
  State<Video> createState() => _VideoState();
}

class _VideoState extends State<Video> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 600,
            width: 400,
            child: ListView.builder(
              itemCount: 1,
                itemBuilder: (BuildContext,int index)
            {
              return Column(
                children: [
                  Container(
                    height: 200,
                    width: 400,
                    decoration: BoxDecoration(
                        image: DecorationImage(image: AssetImage(widget.a),fit: BoxFit.fill)
                    ),
                  ),
                  Text(widget.text,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Text(widget.text1),
                        Text(widget.text2),
                        Text(widget.text3)
                      ],
                    ),
                  )
                ],
              );
            }),

          ),
          ElevatedButton(onPressed: ()
          {
            showModalBottomSheet(context: context, builder: (BuildContext context)
            {
              return Container(
                height: 200,
                width: 400,
                child: ListView.builder(
                  itemCount: liss.length,
                    itemBuilder: (BuildContext,index)
                {
                  return Column(
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 40,
                              width: 40,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage(liss[index].image),
                                    fit: BoxFit.fill),shape: BoxShape.circle
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              Text(liss[index].texts),
                              Text(liss[index].texts1)
                            ],
                          ),
                        ],
                      ),
                    ],
                  );
                }),
              );
            });
          }, child: Text("Comments"))

        ],
      ),
    );
  }
}
