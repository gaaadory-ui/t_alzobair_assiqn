
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('portfolio',style: TextStyle(
            color: Colors.grey.shade800,
            fontFamily: 'Source Sans Pro',
            fontSize: 25.0,
            fontWeight: FontWeight.bold,
          ),),
        ),
        backgroundColor: Colors.grey,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                Container(
                  padding: EdgeInsets.only(top: 25.0),
                  color: Colors.grey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      CircleAvatar(
                        radius: 100.0,
                        backgroundImage: AssetImage('images/profile.jpg'),
                      ),
                      SizedBox(height: 20.0),
                      Text(
                        'Abdulqader Al-saggaf',
                        style: TextStyle(
                          fontFamily: 'Source Sans Pro',
                          fontSize: 40.0,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'SOFTWARE ENGINEER',
                        style: TextStyle(
                          fontFamily: 'Source Sans Pro',
                          color: Colors.grey.shade800,
                          fontSize: 20.0,
                          letterSpacing: 2.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: 20.0,
                        width: 150.0,
                        child: Divider(
                          thickness: 1.50,
                          color: Colors.grey.shade800,
                        ),
                      ),
                    ],
                  ),
                ),
                Card(
                  margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                  child: ListTile(
                    leading: Icon(
                      Icons.phone,
                      color: Colors.grey.shade800,
                    ),
                    title: Text(
                      '+967 775 306 411',
                      style: TextStyle(
                        color: Colors.grey.shade800,
                        fontFamily: 'Source Sans Pro',
                        fontSize: 20.0,
                      ),
                    ),
                  ),
                ),
                Card(
                  margin: EdgeInsets.fromLTRB(25.0, 10.0, 25.0, 10.0),
                  child: ListTile(
                    leading: Icon(
                      Icons.email,
                      color: Colors.grey.shade800,
                    ),
                    title: Text(
                      'abdulgaderalssagaff@gmail.com',
                      style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.grey.shade800,
                        fontFamily: 'Source Sans Pro',
                      ),
                    ),
                  ),
                ),
                Card(
                  margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: <Widget>[
                        Text(
                          'Skills',
                          style: TextStyle(
                            fontSize: 22.0,
                            color: Colors.grey.shade900,
                            fontFamily: 'Source Sans Pro',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10.0),
                        Divider(),
                        ListTile(
                          leading: Icon(
                            Icons.code,
                            color: Colors.grey.shade800,
                          ),
                          title: Text(
                            'Dart & Flutter',
                            style: TextStyle(
                              fontSize: 20.0,
                              color: Colors.grey.shade800,
                              fontFamily: 'Source Sans Pro',
                            ),
                          ),
                        ),
                        ListTile(
                          leading: Icon(
                            Icons.build,
                            color: Colors.grey.shade800,
                          ),
                          title: Text(
                            'Problem Solving',
                            style: TextStyle(
                              fontSize: 20.0,
                              color: Colors.grey.shade800,
                              fontFamily: 'Source Sans Pro',
                            ),
                          ),
                        ),
                        ListTile(
                          leading: Icon(
                            Icons.design_services,
                            color: Colors.grey.shade800,
                          ),
                          title: Text(
                            'UI/UX Design',
                            style: TextStyle(
                              fontSize: 20.0,
                              color: Colors.grey.shade800,
                              fontFamily: 'Source Sans Pro',
                            ),
                          ),
                        ),
                        ListTile(
                          leading: Icon(
                            Icons.storage,
                            color: Colors.grey.shade800,
                          ),
                          title: Text(
                            'Firebase',
                            style: TextStyle(
                              fontSize: 20.0,
                              color: Colors.grey.shade800,
                              fontFamily: 'Source Sans Pro',
                            ),
                          ),
                        ),
                        ListTile(
                          leading: Icon(
                            Icons.bug_report,
                            color: Colors.grey.shade800,
                          ),
                          title: Text(
                            'Testing and Debugging',
                            style: TextStyle(
                              fontSize: 20.0,
                              color: Colors.grey.shade800,
                              fontFamily: 'Source Sans Pro',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
