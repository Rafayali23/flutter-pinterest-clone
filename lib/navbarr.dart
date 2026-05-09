import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'pages/profile_page.dart';
import 'pages/notifications_page.dart';
import 'pages/messages_page.dart';
import 'pages/search_results.dart';

class PinterestNavBar extends StatefulWidget {
  const PinterestNavBar(
      {Key? key, required this.body, this.selectedTab = 0, this.onTab})
      : super(key: key);

  final Widget body;
  final int selectedTab;
  final ValueChanged<int>? onTab;

  @override
  _PinterestNavBarState createState() => _PinterestNavBarState();
}

class _PinterestNavBarState extends State<PinterestNavBar> {
  final kBackground = Colors.white;
  final kBackgroundCompatible = Colors.black;

  @override
  Widget build(BuildContext context) {
    final kIconColorDark = Colors.grey.shade600;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.all(6.0),
          child: Image.asset('pinterest.png', fit: BoxFit.contain),
        ),
        title: Row(
          children: [
            _buildNavButton('Home', 0),
            _buildNavButton('Today', 1),
            const SizedBox(width: 16.0),
            Expanded(child: SizedBox(height: 40.0, child: _buildSearchBar())),
          ],
        ),
        actions: [
          Stack(
            children: [
              Center(
                child: IconButton(
                  icon: Icon(FontAwesomeIcons.solidBell),
                  color: kIconColorDark,
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const NotificationsPage()));
                  },
                ),
              ),
              const NotificationBadge(2),
            ],
          ),
          IconButton(
            icon: Icon(FontAwesomeIcons.solidCommentDots),
            color: kIconColorDark,
            onPressed: () {
              Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const MessagesPage()));
            },
          ),
          InkWell(
            hoverColor: Colors.pink,
            onTap: () {
              Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => const ProfilePage()));
            },
            child: CircleAvatar(
              radius: 18.0,
              backgroundColor: Colors.grey.shade300,
              child: Icon(Icons.person, color: Colors.grey.shade700),
            ),
          ),
          _buildIcon(FontAwesomeIcons.caretDown),
        ],
      ),
      body: widget.body,
    );
  }

  Widget _buildNavButton(String text, int value) {
    final bool isSelected = widget.selectedTab == value;
    return InkWell(
      splashColor: Colors.transparent,
      overlayColor: MaterialStateProperty.all(Colors.transparent),
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      focusColor: Colors.transparent,
      onTap: () {
        widget.onTab?.call(value);
      },
      child: Container(
        padding: const EdgeInsets.all(14.0),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(50.0)),
          color: isSelected ? kBackgroundCompatible : kBackground,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? kBackground : kBackgroundCompatible,
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    final kIconColorDark = Colors.grey.shade600;
    return TextField(
      onSubmitted: (q) {
        if (q.trim().isEmpty) return;
        Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => SearchResults(query: q.trim())));
      },
      decoration: InputDecoration(
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(50.0)),
          borderSide: BorderSide.none,
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(50.0)),
          borderSide: BorderSide.none,
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(50.0)),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12.0,
          vertical: 4.0,
        ),
        filled: true,
        fillColor: Colors.grey.shade200,
        prefixIcon: Icon(Icons.search, color: kIconColorDark),
        hintText: 'Search models',
        hintStyle: TextStyle(color: kIconColorDark),
      ),
    );
  }

  Widget _buildIcon(IconData icon, {Color hoverColor = Colors.green}) {
    final kIconColorDark = Colors.grey.shade600;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: IconButton(
        icon: Icon(icon),
        color: kIconColorDark,
        hoverColor: hoverColor,
        disabledColor: kIconColorDark,
        onPressed: () {},
      ),
    );
  }
}

class NotificationBadge extends StatelessWidget {
  const NotificationBadge(this.counter, {Key? key}) : super(key: key);
  final int counter;

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: counter != 0,
      child: Positioned(
        top: 12.0,
        right: 12.0,
        child: Container(
          child: Center(
            child: Text(
              '$counter',
              style: const TextStyle(color: Colors.white, fontSize: 10.0),
              textAlign: TextAlign.center,
            ),
          ),
          constraints: const BoxConstraints.expand(height: 14, width: 14),
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    );
  }
}
