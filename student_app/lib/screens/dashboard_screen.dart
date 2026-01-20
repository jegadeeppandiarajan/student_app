import 'package:flutter/material.dart';
import '../widgets/drive_card.dart';
import 'placed_drives_tab.dart';
import '../widgets/no_data_widget.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  // -- Drives Tab Data --
  String _drivesSelectedTab = "All";
  final List<String> _drivesTabs = [
    "Opened (0)",
    "All (28)",
    "Not Eligible (12)",
    "Reopened (0)",
    "OnHold (0)"
  ];

  final List<Map<String, dynamic>> _drives = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false, // Hide back button
        title: _buildPremiumTitle(),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none, color: Colors.black),
                onPressed: () {},
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: const Text(
                    '1',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildDrivesTab(),
          const PlacedDrivesTab(),
          _buildProfilePlaceholder(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: 'Drives',
          ),
           BottomNavigationBarItem(
            icon: Icon(Icons.work_outline),
            label: 'Placed Drives',
          ),
           BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildDrivesTab() {
     return Column(
        children: [
          // Scrollable Filter Tabs
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: _drivesTabs.map((tab) {
                  // Simple logic: check if the tab string starts with the selected key
                  final isSelected = tab.startsWith(_drivesSelectedTab); 
                  
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: GestureDetector(
                      onTap: () {
                         setState(() {
                           _drivesSelectedTab = tab.split(' ')[0];
                         });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.black : Colors.grey[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          tab,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          
          // Sort and Filter Buttons
          Container(
            color: Colors.white, 
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.grey.shade300),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.05),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text("Sort", style: TextStyle(fontWeight: FontWeight.bold)),
                          Icon(Icons.keyboard_arrow_down, color: Colors.black54),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey.shade300),
                      boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.05),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                    ),
                    child: Row(
                      children: const [
                        Text("Filter", style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(width: 8),
                        Icon(Icons.tune, size: 20, color: Colors.black54),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Drives List
          Expanded(
            child: _drivesSelectedTab == "Opened" || _drivesSelectedTab == "Reopened" || _drivesSelectedTab == "OnHold" 
            ? _buildNoDataFound() 
            : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _drives.length,
              itemBuilder: (context, index) {
                final drive = _drives[index];
                return DriveCard(
                  companyName: drive['company'],
                  industry: drive['subtitle'],
                  salary: drive['salary'],
                  lastDate: drive['date'],
                  status: drive['status'],
                  statusColor: drive['statusColor'],
                  statusBgColor: drive['statusBgColor'],
                );
              },
            ),
          ),
        ],
      );
  }

  Widget _buildProfilePlaceholder() {
    return const Center(child: Text("Profile Screen"));
  }



  Widget _buildNoDataFound() {
    return const NoDataWidget();
  }

  Widget _buildPremiumTitle() {
      return Text(
        "Placements",
        style: TextStyle(
          color: Colors.black87,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
      );
  }
}
