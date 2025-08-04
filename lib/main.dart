import 'package:flutter/material.dart';

void main() {
  runApp(BApp());
}

class BApp extends StatefulWidget{
  @override
  State<BApp> createState() => _BAppState();
}

class _BAppState extends State<BApp> {
  int teamA=0,teamB=0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.orange,
          title: Text('Points Counter'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text('Team A',style:TextStyle(fontSize: 32),),
                      Text('$teamA',style:TextStyle(fontSize: 150),),
                      ElevatedButton(
                        style:ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          fixedSize:Size(150, 50),
                        )
                        ,onPressed: (){
                          teamA+=1;
                          setState(() {
                          });
                          }
                        , child: Text('Add 1 point')
                        ),
                      Padding(
                        padding: const EdgeInsets.only(top:25),
                        child: ElevatedButton(
                            style:ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              fixedSize:Size(150, 50),
                            )
                            ,onPressed: (){teamA+=2;
                              setState(() {
                              });}
                            , child: Text('Add 2 point')
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top:25),
                        child: ElevatedButton(
                            style:ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              fixedSize:Size(150, 50),
                            )
                            ,onPressed: (){teamA+=3;
                              setState(() {
                              });}
                            , child: Text('Add 3 point')
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 400,
                    child: VerticalDivider(
                      color: Colors.grey,
                      thickness: 2,
                    ),
                  ),
                  Column(
                    children: [
                      Text('Team B',style:TextStyle(fontSize: 32),),
                      Text('$teamB',style:TextStyle(fontSize: 150),),
                      ElevatedButton(
                          style:ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            fixedSize:Size(150, 50),
                          )
                          ,onPressed: (){teamB+=1;
                            setState(() {
                            });}
                          , child: Text('Add 1 point')
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top:25),
                        child: ElevatedButton(
                            style:ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              fixedSize:Size(150, 50),
                            )
                            ,onPressed: (){teamB+=2;
                              setState(() {
                              });}
                            , child: Text('Add 2 point')
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top:25),
                        child: ElevatedButton(
                            style:ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              fixedSize:Size(150, 50),
                            )
                            ,onPressed: (){teamB+=3;
                              setState(() {
                              });}
                            , child: Text('Add 3 point')
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 80),
              child: ElevatedButton(
                  style:ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    fixedSize:Size(150, 50),
                  )
                  ,onPressed: (){teamA=teamB=0;
                    setState(() {
                    });}
                  , child: Text('Reset')
              ),
            ),
          ],
        ),
      ),
    );
  }
}