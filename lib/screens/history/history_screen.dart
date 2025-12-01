import 'package:app/data/vendors_data.dart';
import 'package:flutter/material.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  // Copy vendorsData into history with added date
  late List<Map<String, dynamic>> history;

  @override
  void initState() {
    super.initState();
    // Convert vendorsData into history with a mock date
    history = vendorsData.map((vendor) {
      return {
        "name": vendor["name"],
        "img": vendor["logo"], // Use local asset path
        "location": vendor["location"],
        "date": "24 Nov 2025 • 5:42 PM", // Placeholder date
      };
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Page Title
              const Text(
                "History",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),

              // History List
              Expanded(
                child: history.isEmpty
                    ? _emptyState()
                    : ListView.separated(
                        itemCount: history.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 14),
                        itemBuilder: (_, i) {
                          final item = history[i];
                          return _historyCard(item, i);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // -----------------------------
  // EMPTY STATE UI
  // -----------------------------
  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.history_rounded, size: 50, color: Colors.black26),
          SizedBox(height: 10),
          Text(
            "No history available",
            style: TextStyle(fontSize: 13, color: Colors.black45),
          )
        ],
      ),
    );
  }

  // -----------------------------
  // HISTORY CARD WITH DELETE
  // -----------------------------
  Widget _historyCard(Map item, int index) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          // Vendor Image (use AssetImage for local assets)
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              item["img"],
              width: 55,
              height: 55,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),

          // Text Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item["name"],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item["location"],
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black45,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item["date"],
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.black38,
                  ),
                )
              ],
            ),
          ),

          // Delete Button
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: () => _confirmDelete(index),
          ),
        ],
      ),
    );
  }

  // -----------------------------
  // CONFIRM DELETE MODAL
  // -----------------------------
  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete History"),
        content: const Text("Are you sure you want to delete this record?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () {
              setState(() {
                history.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }
}
