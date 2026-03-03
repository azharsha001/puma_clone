import 'package:flutter/material.dart';
import 'package:mypuma/homepages/accountpage.dart';
import 'package:mypuma/homepages/cartpage.dart';
import 'package:mypuma/homepages/launchespage.dart';
import 'package:mypuma/homepages/pumahomepage.dart';
import 'package:mypuma/shop/shopPage.dart';

class MainDash extends StatefulWidget {
  const MainDash({super.key});

  @override
  State<MainDash> createState() => _MainDashState();
}

class _MainDashState extends State<MainDash> {
  int _selectedIndex = 0;

  final List<GlobalKey<NavigatorState>> _navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];

  void _onItemTapped(int index) {
    if (index == _selectedIndex) {
      _navigatorKeys[index].currentState!
          .popUntil((route) => route.isFirst);
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  Widget _buildOffstageNavigator(int index, Widget child) {
    return Offstage(
      offstage: _selectedIndex != index,
      child: Navigator(
        key: _navigatorKeys[index],
        onGenerateRoute: (settings) {
          return MaterialPageRoute(builder: (_) => child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final currentNavigator = _navigatorKeys[_selectedIndex].currentState;
        if (currentNavigator == null) return false;

        final isFirstRouteInCurrentTab = !await currentNavigator.maybePop();

        if (isFirstRouteInCurrentTab) {
          if (_selectedIndex != 0) {
            setState(() => _selectedIndex = 0);
            return false;
          }
        }

        return isFirstRouteInCurrentTab;
      },
      child: Scaffold(
        body: Stack(
          children: [
            _buildOffstageNavigator(0, const PumaHomePage()),
            _buildOffstageNavigator(1, const Launchespage()),
            _buildOffstageNavigator(2, const Shoppage()),
            _buildOffstageNavigator(3, const CartPage()),
            _buildOffstageNavigator(4, const AccountPage()),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'HOME'),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'LAUNCHES'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'SHOP'),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'CART'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'ACCOUNT'),
          ],
        ),
      ),
    );
  }
}
