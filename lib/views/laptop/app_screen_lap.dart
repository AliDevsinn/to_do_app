import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:to_do_app/constants/Appcolors.dart';
import 'package:to_do_app/views/sign_up_screen.dart';

class AppScreenLap extends StatefulWidget {
  const AppScreenLap({super.key});

  @override
  State<AppScreenLap> createState() => _AppScreenState();
}

class _AppScreenState extends State<AppScreenLap> {
  var titlecontroller = TextEditingController();
  var subtitlecontroller = TextEditingController();

  List inlist = [];
  List listf() {
    List invals = [];
    return invals;
  }

  var todolist = [];
  var containerlist = [];
  void inscreen(BuildContext context, int index) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (BuildContext bc) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter modelSetState) {
            return FractionallySizedBox(
              heightFactor: 1,
              widthFactor: 1,
              child: Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                color: Appcolors().bg,
                child: Column(
                  children: [
                    Container(
                      height: 50,
                      color: Appcolors().bg,
                      child: Row(
                        children: [
                          SizedBox(width: 10),
                          InkWell(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Icon(
                              Icons.arrow_back,
                              color: Appcolors().white,
                              size: 30,
                            ),
                          ),
                          SizedBox(width: 20),
                          Text(
                            "${todolist[index]["title"]}",
                            style: TextStyle(color: Appcolors().white),
                          ),
                        ],
                      ),
                    ),
                    Divider(color: Appcolors().grey, thickness: 0.7),
                    Expanded(
                      child: ListView.builder(
                        itemCount: inlist.length,
                        itemBuilder: (context, index) {
                          return Container(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            height: 50,
                            width: MediaQuery.of(context).size.width,
                            color: Appcolors().bg,
                            child: Row(
                              children: [
                                Icon(
                                  Icons.check_circle_outline,
                                  color: Appcolors().grey,
                                ),
                                SizedBox(width: 15),
                                Text(
                                  "${inlist[index]}",
                                  style: TextStyle(color: Appcolors().white),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    Positioned(
                      bottom: 0,
                      child: Stack(
                        children: [
                          Container(
                            height: 70,
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(color: Appcolors().bg),
                            child: Row(
                              children: [
                                SizedBox(width: 20),
                                Container(
                                  clipBehavior: Clip.none,
                                  height: 40,
                                  width:
                                      MediaQuery.of(context).size.width * 0.4,
                                  decoration: BoxDecoration(
                                    color: Appcolors().listcolor,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SizedBox(width: 10),
                                      Icon(
                                        Icons.mic,
                                        size: 25,
                                        color: Appcolors().cyan,
                                      ),
                                      SizedBox(width: 30),

                                      Expanded(
                                        child: Center(
                                          child: TextField(
                                            controller: subtitlecontroller,
                                            decoration: InputDecoration(
                                              border: InputBorder.none,
                                            ),
                                            style: TextStyle(
                                              color: Appcolors().white,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        height: 40,
                                        width: 40,
                                        decoration: BoxDecoration(
                                          color: Appcolors().Black,
                                          borderRadius: BorderRadius.only(
                                            topRight: Radius.circular(20),
                                            bottomRight: Radius.circular(20),
                                          ),
                                        ),
                                        child: InkWell(
                                          onTap: () {
                                            setState(() {
                                              var add = listf();
                                              if (subtitlecontroller
                                                  .text
                                                  .isNotEmpty) {
                                                add.add([
                                                  subtitlecontroller.text,
                                                ]);
                                                inlist.add(add);
                                                subtitlecontroller.clear();
                                              }
                                            });
                                          },
                                          child: Icon(
                                            Icons.add_circle_rounded,
                                            color: Appcolors().cyan,
                                            size: 30,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void deletealert(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Appcolors().bg,
          title: Text("Delete", style: TextStyle(color: Appcolors().white)),

          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // close dialog
                  },
                  child: Text(
                    "Cancel",
                    style: TextStyle(color: Appcolors().red),
                  ),
                ),

                TextButton(
                  onPressed: () {
                    setState(() {
                      todolist.removeAt(index);
                      inlist.removeAt(index);
                    });
                    Navigator.of(context).pop();
                    // close dialog
                  },
                  child: Text(
                    "Delete",
                    style: TextStyle(color: Appcolors().red),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  void bottomsheet() {
    showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(20),
      ),
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 200,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            color: Appcolors().listcolor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  "Create new list",
                  style: TextStyle(
                    color: Appcolors().white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 5, 10, 4),
                child: Text(
                  "Title",
                  style: TextStyle(
                    color: Appcolors().lightgrey,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: TextField(
                  style: TextStyle(color: Appcolors().white),
                  cursorColor: Appcolors().cyan,
                  controller: titlecontroller,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Appcolors().cyan),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Appcolors().cyan),
                    ),

                    fillColor: Appcolors().cyan,
                    focusColor: Appcolors().cyan,
                  ),
                ),
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);

                      setState(() {});
                      titlecontroller.clear();
                    },
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                        color: Appcolors().white,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);

                      setState(() {
                        todolist.add({"title": titlecontroller.text});
                      });
                      titlecontroller.clear();
                    },
                    child: Text(
                      "Add",
                      style: TextStyle(
                        color: Appcolors().cyan,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Appcolors().bg,
      drawer: Drawer(
        backgroundColor: Appcolors().bg,
        surfaceTintColor: Appcolors().bg,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(Icons.sunny, color: Appcolors().white),
                SizedBox(width: 20),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                "Hi!",
                style: TextStyle(
                  color: Appcolors().white,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            SizedBox(height: 15),
            Divider(color: Appcolors().grey, thickness: 0.4),
            SizedBox(height: 20),
            Column(
              children: [
                ListTile(
                  leading: Icon(Icons.star, color: Appcolors().green, size: 20),
                  title: Text(
                    "Rate us",
                    style: TextStyle(color: Appcolors().white),
                  ),
                ),

                ListTile(
                  leading: Icon(
                    Icons.lightbulb,
                    color: Appcolors().yellow,
                    size: 20,
                  ),
                  title: Text(
                    "Send feedback",
                    style: TextStyle(color: Appcolors().white),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.share, color: Appcolors().red, size: 20),
                  title: Text(
                    "Recommended",
                    style: TextStyle(color: Appcolors().white),
                  ),
                ),
              ],
            ),
            Spacer(),
            ListTile(
              leading: Icon(Icons.logout, color: Appcolors().red, size: 20),
              title: Text("Logout", style: TextStyle(color: Appcolors().white)),
            ),
            ListTile(
              leading: Icon(Icons.delete, color: Appcolors().red, size: 20),
              title: Text(
                "Delete account",
                style: TextStyle(color: Appcolors().white),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Text(
                "Privacy polocy & Term and conditions",
                style: TextStyle(
                  color: Appcolors().grey,
                  decoration: TextDecoration.underline,
                  decorationColor: Appcolors().white,
                  fontSize: 12,
                ),
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Appcolors().white),
        backgroundColor: Appcolors().bg,
        title: Text(
          "My lists",
          style: TextStyle(
            color: Appcolors().white,
            fontSize: 20,
            fontWeight: FontWeight.w900,
          ),
        ),
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SignUpScreen()),
              );
            },
            child: Text(
              "Sign in",
              style: TextStyle(color: Appcolors().white, fontSize: 15),
            ),
          ),
          SizedBox(width: 15),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        backgroundColor: Appcolors().cyan,
        child: Icon(Icons.add, color: Appcolors().bg),
        onPressed: () {
          // newlist();
          bottomsheet();
          setState(() {});
        },
      ),
      body: todolist.isEmpty
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: size.height * 0.35),
                    Image.asset("assets/clip.png", height: size.height * 0.2),
                    SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: Text(
                        "You dont have any lists yet, tap button to create one",
                        style: TextStyle(
                          color: Appcolors().white,
                          fontSize: 16,
                          letterSpacing: -.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            )
          : ListView.builder(
              itemCount: todolist.length, // Replace with your list length
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(0.0),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        containerlist.add(inscreen);
                        inscreen(context, index);
                      });
                    },
                    child: Card(
                      child: Container(
                        height: 70,
                        width: size.width * 0.7,
                        decoration: BoxDecoration(
                          color: Appcolors().listcolor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: ListTile(
                            leading: Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                color: Appcolors().listcolor,
                                border: Border.all(color: Appcolors().white),
                                borderRadius: BorderRadius.circular(50),
                              ),
                            ),
                            title: Text(
                              todolist[index]["title"],
                              style: TextStyle(color: Appcolors().white),
                            ),
                            trailing: InkWell(
                              onTap: () {
                                deletealert(context, index);
                                setState(() {});
                              },
                              child: Icon(
                                Icons.delete,
                                color: Appcolors().cyan,
                                size: 30,
                              ),
                            ),
                            // subtitle: Text(todolist[index]["subtitle"]),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
