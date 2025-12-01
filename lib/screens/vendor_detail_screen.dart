import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class VendorDetailScreen extends StatelessWidget {
  final Map<String, dynamic> vendor;

  const VendorDetailScreen({super.key, required this.vendor});

  // Launch phone
  Future<void> _launchPhone(BuildContext context, String phone) async {
    final Uri uri = Uri(scheme: 'tel', path: phone);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Cannot make a call to $phone')),
      );
    }
  }

  // Launch email
  Future<void> _launchEmail(BuildContext context, String email) async {
    final Uri uri = Uri(scheme: 'mailto', path: email);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Cannot send email to $email')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Sliver AppBar with hero image
          SliverAppBar(
            pinned: true,
            expandedHeight: 250,
            backgroundColor: Colors.blue.shade700,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                vendor["name"],
                style: const TextStyle(fontSize: 16),
              ),
              background: Hero(
                tag: vendor["logo"],
                child: Image.asset(
                  vendor["logo"],
                  fit: BoxFit.cover,
                ),
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          // Body content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Rating + Location
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber.shade700, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        vendor["rating"].toString(),
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          const Icon(Icons.location_on,
                              size: 18, color: Colors.grey),
                          const SizedBox(width: 2),
                          Text(
                            vendor["location"],
                            style: const TextStyle(
                                fontSize: 13, color: Colors.black54),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Description
                  Text(
                    vendor["description"],
                    style: const TextStyle(fontSize: 14.5, height: 1.5),
                  ),
                  const SizedBox(height: 20),

                  // Call & Chat buttons
                  Row(
                    children: [
                      if (vendor.containsKey("phone"))
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () =>
                                _launchPhone(context, vendor["phone"]),
                            icon: const Icon(Icons.call),
                            label: const Text("Call"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("Chat feature coming soon!")),
                            );
                          },
                          icon: const Icon(Icons.chat),
                          label: const Text("Chat"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Services Offered
                  const Text("Services Offered",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: vendor["services"].map<Widget>((service) {
                      return Chip(
                        label: Text(service),
                        backgroundColor: Colors.blueGrey.shade50,
                        avatar: const Icon(Icons.check_circle,
                            color: Colors.green, size: 18),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),

                  // Testimonials
                  const Text("Testimonials",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  ...vendor["testimonials"].map<Widget>((t) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.blueGrey.shade50,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text("“$t”",
                          style: const TextStyle(
                              fontSize: 14, fontStyle: FontStyle.italic)),
                    );
                  }).toList(),
                  const SizedBox(height: 24),

                  // Contact Info
                  const Text("Contact Info",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  if (vendor.containsKey("email"))
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading:
                          const Icon(Icons.email_outlined, color: Colors.grey),
                      title: Text(vendor["email"]),
                      trailing: IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: () => _launchEmail(context, vendor["email"]),
                      ),
                    ),
                  if (vendor.containsKey("phone"))
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading:
                          const Icon(Icons.phone_outlined, color: Colors.grey),
                      title: Text(vendor["phone"]),
                      onTap: () => _launchPhone(context, vendor["phone"]),
                    ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
