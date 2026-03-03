import 'dart:math';

import 'package:flutter/material.dart';

import 'screens/members_screen.dart';

void main() {
  runApp(TwiceApp());
}

class TwiceApp extends StatelessWidget {
  TwiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TWICE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFFFF6B6B),
        ),
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 1;

  final List<Widget> _screens = [
    _FeedScreen(),
    MembersScreen(),
    OrderScreen(),
    _ToursScreen(),
    _AboutScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFFFF6B6B),
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined), label: 'Лента'),
          BottomNavigationBarItem(
              icon: Icon(Icons.people_outline), label: 'Участницы'),
          BottomNavigationBarItem(
              icon: Icon(Icons.album_outlined), label: 'Альбомы'),
          BottomNavigationBarItem(
              icon: Icon(Icons.map_outlined), label: 'Туры'),
          BottomNavigationBarItem(
              icon: Icon(Icons.info_outline), label: 'О группе'),
        ],
      ),
    );
  }
}

class _FeedScreen extends StatelessWidget {
  _FeedScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Лента')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return Padding(
                    padding: EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          "assets/images/123.png",
                          fit: BoxFit.cover,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          "Amet minim mollit",
                          style: TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Text(
                            "Non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit \n mollit. ")
                      ],
                    ));
              },
            ),
          ),
        ],
      ),
    );
  }
}

class OrderScreen extends StatefulWidget {
  OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  int count1 = 2;
  int count2 = 1;

  @override
  Widget build(BuildContext context) {
    int total = count1 * 3000 + count2 * 1500;

    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        title: Text("Оформление заказа"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            buildItem(
              price: 3000,
              count: count1,
              onPlus: () => setState(() => count1++),
              onMinus: () {
                if (count1 > 0) {
                  setState(() => count1--);
                }
              },
            ),
            Divider(height: 40),
            buildItem(
              price: 1500,
              count: count2,
              onPlus: () => setState(() => count2++),
              onMinus: () {
                if (count2 > 0) {
                  setState(() => count2--);
                }
              },
            ),
            Divider(height: 40),
            Spacer(),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Всего $total сом",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                child: Text(
                  "Купить",
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  final random = Random();
                  bool isSuccess = random.nextBool();

                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isSuccess ? Icons.check : Icons.close,
                              size: 50,
                              color: isSuccess ? Colors.blue : Colors.red,
                            ),
                            SizedBox(height: 20),
                            Text(
                              isSuccess
                                  ? "Оплата прошла успешно!"
                                  : "Оплата не прошла",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 20),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepOrange,
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text(
                                isSuccess
                                    ? "На главную"
                                    : "Попробовать ещё раз",
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildItem({
    required int price,
    required int count,
    required VoidCallback onPlus,
    required VoidCallback onMinus,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          'assets/images/123.png',
          width: 80,
          height: 80,
          fit: BoxFit.cover,
        ),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Цена"),
              Text(
                "$price сом",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  counterButton("+", onPlus),
                  SizedBox(width: 16),
                  Text(
                    "$count",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 16),
                  counterButton("-", onMinus),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget counterButton(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 45,
        height: 35,
        decoration: BoxDecoration(
          color: Colors.deepOrange,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class _ToursScreen extends StatelessWidget {
  _ToursScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Туры')),
    );
  }
}

class _AboutScreen extends StatelessWidget {
  _AboutScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('О группе')),
    );
  }
}
