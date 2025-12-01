import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  // ---------------------------------------------
  // SAMPLE CATEGORY DATA (You can replace/expand)
  // ---------------------------------------------
  final List<Map<String, dynamic>> vendorCategories = const [
    {
      "name": "Electricians",
      "icon": Icons.lightbulb_circle_rounded,
      "color": Color(0xFF4A90E2),
    },
    {
      "name": "Plumbers",
      "icon": Icons.plumbing_rounded,
      "color": Color(0xFFE67E22),
    },
    {
      "name": "Carpenters",
      "icon": Icons.handyman_rounded,
      "color": Color(0xFF27AE60),
    },
    {
      "name": "Mechanics",
      "icon": Icons.build_circle_rounded,
      "color": Color(0xFFC0392B),
    },
    {
      "name": "Painters",
      "icon": Icons.format_paint_rounded,
      "color": Color(0xFF8E44AD),
    },
    {
      "name": "Cleaning Services",
      "icon": Icons.cleaning_services_rounded,
      "color": Color(0xFF16A085),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Search Vendors",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),

      // -----------------------------------------
      // BODY
      // -----------------------------------------
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _searchBox(),
            const SizedBox(height: 20),
            const Text(
              "Browse Categories",
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87),
            ),
            const SizedBox(height: 12),
            Expanded(child: _categoryGrid(context)),
          ],
        ),
      ),
    );
  }

  // -------------------------------------------------
  // SEARCH TEXT BOX (FAKE for UI)
  // -------------------------------------------------
  Widget _searchBox() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black12.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Row(
        children: const [
          Icon(Icons.search_rounded, size: 20, color: Colors.black54),
          SizedBox(width: 10),
          Text(
            "Search vendors, categories...",
            style: TextStyle(color: Colors.black45, fontSize: 13),
          )
        ],
      ),
    );
  }

  // ----------------------------------------------------
  // CATEGORY GRID CARDS
  // ----------------------------------------------------
  Widget _categoryGrid(BuildContext context) {
    return GridView.builder(
      itemCount: vendorCategories.length,
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 1.1,
      ),
      itemBuilder: (_, i) {
        final cat = vendorCategories[i];

        return GestureDetector(
          onTap: () {
            _showCategoryPopup(context, cat["name"]);
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 3))
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: cat["color"].withOpacity(0.15),
                  child: Icon(
                    cat["icon"],
                    color: cat["color"],
                    size: 30,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  cat["name"],
                  style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ----------------------------------------------------
  // POPUP WHEN CATEGORY CLICKED
  // ----------------------------------------------------
  void _showCategoryPopup(BuildContext context, String category) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: 200,
          child: Column(
            children: [
              Text(
                "$category Vendors",
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "You can integrate search results here.\nFilter vendors by category and display them.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54, fontSize: 13),
              ),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  "Close",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
