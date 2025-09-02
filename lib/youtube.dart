import 'package:flutter/material.dart';
import 'package:youtubee/mode.dart';
import 'package:youtubee/video.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              height: 35,
              width: 45,
              decoration: BoxDecoration(
                image:DecorationImage(image: AssetImage("assets/you.png"),fit: BoxFit.fill)
              ),
            ),
            Text("YouTube")
          ],
        ),
        actions: [Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.cast),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.timelapse),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.search),
            )
          ],
        )],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
             Container(
                height: 40,
                width: 400,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: lis2.length,
                    itemBuilder: (BuildContext,int index)
                {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(lis2[index].text),
                  );
                }),
              ),

            Container(
                height: 700,
                width: 400,
                child: ListView.builder(
                  itemCount: lis.length,
                    itemBuilder: (BuildContext,int index)
                {
                  return GestureDetector(
                    onTap: ()
                    {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Video(
                        a: lis[index].image, text: lis[index].text,
                        text1: lis[index].text1, text2:lis[index].text2, text3: lis[index].text3)));
                    },
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 200,
                            width: 400,
                            decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage(lis[index].image),fit: BoxFit.fill)
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  image: DecorationImage(image: AssetImage(lis[index].image),fit: BoxFit.fill),shape: BoxShape.circle
                                ),
                              ),
                              Column(
                                children: [
                                  Text(lis[index].text,style: TextStyle(fontSize:16,fontWeight: FontWeight.bold),),
                                  Row(
                                    children: [
                                      Text(lis[index].text1),
                                      Text("."),
                                      Text(lis[index].text2),
                                      Text("."),
                                      Text(lis[index].text3)
                                    ],
                                  )
                                ],
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  );
                }),
              ),
          ],
        ),
      ),
    );
  }
}
