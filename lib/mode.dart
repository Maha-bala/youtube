import 'package:flutter/material.dart';

class Mode
{
  String? image;
  String? text;

  Mode(this.image,this.text);
}
List<dynamic> lis2=datamm.map((e)=>Mode(e["image"],e["text"])).toList();

var datamm=
[
  {"image":"assets/heads.jpg","text":"All"},
  {"image":"assets/ph.jpg","text":"New to you"},
  {"image":"assets/panda.jpg","text":"Music"},
  {"image":"assets/jack.jpg","text":"Bal Ganesh"},
  {"image":"assets/dress.jpg","text":"Dramedy"},
  {"image":"assets/water.jpg","text":"satire"},


];

class Model
{
  String? image;
  String? text;
  String? text1;
  String? text2;
  String? text3;


  Model(this.image,this.text,this.text1,this.text2,this.text3);
}
List<dynamic> lis=datam.map((e)=>Model(e["image"],e["text"],e["text1"],e["text2"],e["text3"])).toList();

var datam=
[
  {"image":"assets/s1.jpeg","text":"Animation cartoon videos","text1":"Anime","text2":"1M views","text3":"3 months ago"},
  {"image":"assets/s2.jpeg","text":"Viral characters--season 2 live now","text1":"Anime","text2":"1M views","text3":"3 months ago"},
  {"image":"assets/s3.jpeg","text":"Kids play Zone music station","text1":"Anime","text2":"1M views","text3":"3 months ago"},
  {"image":"assets/s4.jpg","text":"Friends pavangal on the street","text1":"Anime","text2":"1M views","text3":"3 months ago"},
  {"image":"assets/s5.jpeg","text":"Reels pavangal ","text1":"Anime","text2":"1M views","text3":"3 months ago"},
  {"image":"assets/s6.jpeg","text":"Start Cooking with madras samayal","text1":"Anime","text2":"1M views","text3":"3 months ago"},
  {"image":"assets/s7.jpeg","text":"Smart chef challenges","text1":"Anime","text2":"1M views","text3":"3 months ago"},
];


class Models
{
  String? image;
  String? texts;
  String? texts1;


  Models(this.image,this.texts,this.texts1);
}
List<dynamic> liss=datas.map((e)=>Models(e["image"],e["texts"],e["texts1"])).toList();

var datas=
[
  {"image":"assets/s1.jpeg","texts":"What a anime","texts1":"Must watch"},
  {"image":"assets/s2.jpeg","texts":"Viral characters are the power","texts1":"Anime"},
  {"image":"assets/s3.jpeg","texts":"Cook and have fun","texts1":"Anime"},
  {"image":"assets/s4.jpg","texts":"Cook and have fun","texts1":"Anime"},
  {"image":"assets/s5.jpeg","texts":"Reels pavangal ","texts1":"Anime"},
  {"image":"assets/s6.jpeg","texts":"Start Cooking with madras samayal","texts1":"Cook and have fun"},
  {"image":"assets/s7.jpeg","texts":"Smart chef challenges","texts1":"Cook and have fun"},
];




