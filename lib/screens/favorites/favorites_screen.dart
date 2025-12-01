import 'package:flutter/material.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  // Converted vendor data from your Vendor model → List<Map>
  List<Map<String, dynamic>> vendors = [
    {
      "name": "Vendor A",
      "location": "Kathmandu",
      "rating": 4.5,
      "logo": "assets/icons/vendors/v1.png",
      "description":
          "High-quality products with excellent customer satisfaction.",
      "favorite": true,
    },
    {
      "name": "Vendor B",
      "location": "Lalitpur",
      "rating": 4.0,
      "logo": "assets/icons/vendors/v2.png",
      "description": "Affordable pricing and fast delivery service.",
      "favorite": true,
    },
    {
      "name": "Vendor C",
      "location": "Bhaktapur",
      "rating": 4.2,
      "logo": "assets/icons/vendors/v3.png",
      "description": "Premium materials with on-time delivery guarantee.",
      "favorite": true,
    },
    {
      "name": "Vendor D",
      "location": "Pokhara",
      "rating": 4.3,
      "logo": "assets/icons/vendors/v4.png",
      "description": "Eco-friendly & sustainable product solutions.",
      "favorite": true,
    },
    {
      "name": "Vendor E",
      "location": "Chitwan",
      "rating": 4.1,
      "logo": "assets/icons/vendors/v5.png",
      "description": "Large inventory selection & reliable supply.",
      "favorite": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      // ------------------------------
      //             APPBAR
      // ------------------------------
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_ios_new_rounded,
              size: 20, color: Colors.black),
        ),
        centerTitle: true,
        title: const Text(
          "Favorite Vendors",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
      ),

      // ------------------------------
      //             BODY
      // ------------------------------
      body: vendors.isEmpty
          ? const Center(
              child: Text(
                "No favorites yet",
                style: TextStyle(fontSize: 16, color: Colors.black45),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: vendors.length,
              itemBuilder: (context, index) {
                return _vendorCard(vendors[index], index);
              },
            ),
    );
  }

  // ------------------------------
  //       VENDOR CARD WIDGET
  // ------------------------------
  Widget _vendorCard(Map vendor, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          // ----- Vendor Image -----
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(18),
              bottomLeft: Radius.circular(18),
            ),
            child: Image.asset(
              vendor["logo"],
              width: 110,
              height: 95,
              fit: BoxFit.cover,
            ),
          ),

          // ----- Vendor Details -----
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vendor["name"],
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14.5,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Location
                  Row(
                    children: [
                      const Icon(Icons.location_on_rounded,
                          size: 15, color: Colors.grey),
                      const SizedBox(width: 3),
                      Text(
                        vendor["location"],
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 12.5,
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 4),

                  // Rating
                  Row(
                    children: [
                      const Icon(Icons.star_rounded,
                          size: 15, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(
                        vendor["rating"].toString(),
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // Short Description
                  Text(
                    vendor["description"],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: Colors.black45,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ----- Favorite Toggle -----
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  vendors.removeAt(index); // 🔥 Removes from favorites list
                });
              },
              child: const Icon(
                Icons.favorite_rounded,
                color: Colors.red,
                size: 26,
              ),
            ),
          )
        ],
      ),
    );
  }
}
