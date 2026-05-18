import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Basic UI Part 1',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const BasicUIScreen(),
    );
  }
}

class BasicUIScreen extends StatelessWidget {
  const BasicUIScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ── AppBar ──────────────────────────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text(
          'Basic UI Demo',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.notifications_outlined),
          ),
        ],
      ),

      // ── Body ────────────────────────────────────────────────────────────────
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome banner
              _WelcomeBanner(),

              const SizedBox(height: 20),

              // Section title
              const Text(
                'Categories',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              // Row of category cards
              _CategoryRow(),

              const SizedBox(height: 24),

              // Section title
              const Text(
                'Featured',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              // Featured items list
              _FeaturedList(),
            ],
          ),
        ),
      ),

    );
  }
}

// ── Welcome Banner ─────────────────────────────────────────────────────────────
class _WelcomeBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.deepPurple, Colors.purpleAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Text side
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Hello, Flutter! 👋',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Explore basic UI widgets\nand layouts today.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Icon side
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(50),
            ),
            child: const Icon(Icons.flutter_dash, color: Colors.white, size: 40),
          ),
        ],
      ),
    );
  }
}

// ── Category Row ───────────────────────────────────────────────────────────────
class _CategoryRow extends StatelessWidget {
  final _categories = const [
    _Category(icon: Icons.widgets, label: 'Widgets', color: Colors.orange),
    _Category(icon: Icons.palette, label: 'Styling', color: Colors.pink),
    _Category(icon: Icons.layers, label: 'Layout', color: Colors.teal),
    _Category(icon: Icons.devices, label: 'Responsive', color: Colors.blue),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: _categories
          .map((c) => Expanded(child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: _CategoryCard(category: c),
              )))
          .toList(),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final _Category category;
  const _CategoryCard({required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: category.color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(category.icon, color: category.color, size: 28),
          const SizedBox(height: 6),
          Text(
            category.label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: category.color,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _Category {
  final IconData icon;
  final String label;
  final Color color;
  const _Category({required this.icon, required this.label, required this.color});
}

// ── Featured List ──────────────────────────────────────────────────────────────
class _FeaturedList extends StatelessWidget {
  final _items = const [
    _Item(
      icon: Icons.view_quilt,
      title: 'Scaffold & AppBar',
      subtitle: 'The backbone of every Flutter screen.',
      color: Colors.deepPurple,
    ),
    _Item(
      icon: Icons.text_fields,
      title: 'Text Widget',
      subtitle: 'Display and style text with ease.',
      color: Colors.indigo,
    ),
    _Item(
      icon: Icons.crop_square,
      title: 'Container',
      subtitle: 'Box model: size, color, padding, radius.',
      color: Colors.teal,
    ),
    _Item(
      icon: Icons.table_rows,
      title: 'Row & Column',
      subtitle: 'Arrange children horizontally or vertically.',
      color: Colors.orange,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _items
          .map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _FeaturedCard(item: item),
              ))
          .toList(),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  final _Item item;
  const _FeaturedCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Leading icon
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: item.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(item.icon, color: item.color, size: 26),
          ),
          const SizedBox(width: 14),
          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.subtitle,
                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.black38),
        ],
      ),
    );
  }
}

class _Item {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  const _Item({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });
}
