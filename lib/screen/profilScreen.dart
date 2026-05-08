import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/about/checkout_model.dart';
import 'package:flutter_ecommerce_app/screen/aboutscreen.dart';
import 'package:flutter_ecommerce_app/colortheme.dart';
import 'package:flutter_ecommerce_app/screen/loginpage.dart';
import 'package:flutter_ecommerce_app/screen/my_orders.dart';
import 'package:flutter_ecommerce_app/screen/wishlist_screen.dart';
import 'package:flutter_ecommerce_app/token.dart';
import 'package:flutter_ecommerce_app/widgets/profile%20widget.dart';

class Profilscreen extends StatefulWidget {
  const Profilscreen({super.key});

  @override
  State<Profilscreen> createState() => _ProfilscreenState();
}

class _ProfilscreenState extends State<Profilscreen> {
  NewAddress? _selectedAddress;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        body: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              const SizedBox(height: 10),
              
              // Address section
              _buildAddressSection(),
              
            
              
              // Profile options
             
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: 4,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 per row
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 3.2, // wider boxes
              ),
              itemBuilder: (context, index) {
                final List<Map<String, dynamic>> options = [
          {
            'icon': Icons.shopping_bag_outlined,
            'title': 'Orders',
            'color': Color(0xFF2B2F73),
            'onTap': () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>MyOrdersScreen())); 
            },
          },
          {
            'icon': Icons.favorite_border,
            'title': 'Wishlist',
            'color': Color(0xFF2B2F73),
            'onTap': () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>WishlistScreen()));
            },
          },
          {
            'icon': Icons.card_giftcard_outlined,
            'title': 'Coupons',
            'color': Color(0xFF2B2F73),
            'onTap': () {},
          },
          {
            'icon': Icons.headset_mic_outlined,
            'title': 'Help Center',
            'color': Color(0xFF2B2F73),
            'onTap': () {},
          },
                ];
              
                final item = options[index];
              
                return InkWell(
          onTap: item['onTap'],
          borderRadius: BorderRadius.circular(10),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.black12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item['icon'], color: item['color'], size: 22),
                const SizedBox(width: 8),
                Text(
                  item['title'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            
          ),
                
                );
              },
                ),
                 
              
              ),
              SizedBox(height: 10),
              ProfileOptionsList(),
             SizedBox(height: 5),
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: InkWell(
    onTap: () {
     Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginPage()));
    },
    borderRadius: BorderRadius.circular(12),
    splashColor: Colors.red.withOpacity(0.1),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
       
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Text(
          'Logout',
          style: TextStyle(
            color: Colors.red,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),
    ),
  ),
),
SizedBox(height: 20,)

            ]
          ),
        ),
      ),
    );
  }

  // -------------------- Address Section --------------------
 Widget _buildAddressSection() {
  final List<NewAddress> savedAddresses = [
    NewAddress(
      address: "Mubashir House, Kodumunda, Kerala - 679338",
      contact: 8592947938,
      type: "Home",
    ),
    NewAddress(
      address: "Erguo Office, Calicut Beach, Kerala - 673032",
      contact: 9876501234,
      type: "Office",
    ),
  ];

  // Default address if none selected
  _selectedAddress ??= savedAddresses.first;

  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    padding: const EdgeInsets.all(0),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 6,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🔹 Header (title + change button)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Delivery Address",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              InkWell(
                onTap: () => _showAddressDialog(editing: true),
                child: const Text(
                  "Change",
                  style: TextStyle(
                    color: Color(0xFF2B2F73),
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),

        // 🔹 Address content
        Padding(
          padding:
              const EdgeInsets.only(left: 16, right: 16, top: 12, bottom: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Row: Home / Office badge
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2B2F73).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFF2B2F73)),
                    ),
                    child: Text(
                      _selectedAddress!.type.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF2B2F73),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Address text
              Text(
                _selectedAddress!.address,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.black87,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 6),

              // Contact info
              Text(
                "📞 ${_selectedAddress!.contact}",
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 12),
              const Divider(height: 1, color: Colors.black12),

              // 🔹 Action row (use saved address / add new)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      _showAddressDialog(editing: false);
                    },
                    icon: const Icon(Icons.add_location_alt_outlined,
                        color: Color(0xFF2B2F73)),
                    label: const Text(
                      "Add New Address",
                      style: TextStyle(
                        color: Color(0xFF2B2F73),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert, color: Colors.black54),
                    onSelected: (value) {
                      if (value == 'Home') {
                        setState(() => _selectedAddress = savedAddresses[0]);
                      } else if (value == 'Office') {
                        setState(() => _selectedAddress = savedAddresses[1]);
                      } else if (value == 'Edit') {
                        _showAddressDialog(editing: true);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'Home',
                        child: Text('Use Home Address'),
                      ),
                      const PopupMenuItem(
                        value: 'Office',
                        child: Text('Use Office Address'),
                      ),
                      const PopupMenuDivider(),
                      const PopupMenuItem(
                        value: 'Edit',
                        child: Text('Edit Current Address'),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}


  // -------------------- Address Dialog --------------------
  void _showAddressDialog({bool editing = false}) {
    final formKey = GlobalKey<FormState>();
    final addressController = TextEditingController(
        text: editing ? _selectedAddress?.address ?? '' : '');
    final contactController = TextEditingController(
        text: editing ? _selectedAddress?.contact.toString() ?? '' : '');
    String type = editing ? _selectedAddress?.type ?? 'Home' : 'Home';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(editing ? 'Edit Address' : 'Add New Address'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: addressController,
                decoration: const InputDecoration(
                    labelText: 'Full Address', border: OutlineInputBorder()),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Enter address' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: contactController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                    labelText: 'Contact Number',
                    border: OutlineInputBorder()),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Enter contact number' : null,
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: type,
                decoration: const InputDecoration(
                    labelText: 'Address Type', border: OutlineInputBorder()),
                items: ['Home', 'Office', 'Other']
                    .map((e) =>
                        DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => type = val ?? 'Home',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2B2F73),
            ),
            onPressed: () {
              if (formKey.currentState!.validate()) {
                setState(() {
                  _selectedAddress = NewAddress(
                    address: addressController.text,
                    contact: int.parse(contactController.text),
                    type: type,
                  );
                });
                Navigator.pop(context);
              }
            },
            child: Text(editing ? 'Update' : 'Add',style: TextStyle(color: Colors.white),),
          ),
        ],
      ),
    );
  }

  // -------------------- Profile Option Card --------------------
  Widget buildProfileOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? color,
    Color? textColor,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          child: Row(
            children: [
              Icon(icon, color: color ?? Colors.black87),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    color: textColor ?? Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios,
                  size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
