import 'package:flutter/material.dart';
import '../about/models/sitecard_modelapi.dart'; // Make sure this is correct

class SiteCardWidget extends StatelessWidget {
  final SiteCardModel siteCard;

  const SiteCardWidget({super.key, required this.siteCard});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: siteCard.image.link.isNotEmpty
      ? Image.network(
          'http://192.168.1.45:8000${siteCard.image.link.replaceAll('\\', '/')}',
          width: 60,
          height: 60,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.broken_image, size: 40),
        )
      : const Icon(Icons.image, size: 40),
),

        title: Text(
          siteCard.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            'Expires: ${siteCard.expireDate}',
            style: const TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: siteCard.isThirdParty ? Colors.green[50] : Colors.blue[50],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                siteCard.isThirdParty ? "3rd Party" : "Verified",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color:
                      siteCard.isThirdParty ? Colors.green : Colors.blue,
                ),
              ),
            ),
          ],
        ),
        onTap: () {
          // Optional: navigate or show details
        },
      ),
    );
  }
}
