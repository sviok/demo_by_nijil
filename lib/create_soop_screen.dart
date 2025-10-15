import 'package:flutter/material.dart';

class CreateSoopScreen extends StatefulWidget {
  @override
  State<CreateSoopScreen> createState() => _CreateSoopScreenState();
}

class _CreateSoopScreenState extends State<CreateSoopScreen> {
  String selectedCategory = 'Sports'; // Tracks selected category

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: Icon(Icons.arrow_back, color: Colors.black),
        title: Text('Create Soop', style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Name', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            TextField(
              decoration: InputDecoration(
                hintText: 'Evening Football',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            SizedBox(height: 16),
            Text('Category', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: CategoryButton(
                    icon: Icons.sports_soccer,
                    label: 'Sports',
                    selected: selectedCategory == 'Sports',
                    onTap: () {
                      setState(() {
                        selectedCategory = 'Sports';
                      });
                    },
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: CategoryButton(
                    icon: Icons.fitness_center,
                    label: 'Fitness',
                    selected: selectedCategory == 'Fitness',
                    onTap: () {
                      setState(() {
                        selectedCategory = 'Fitness';
                      });
                    },
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: CategoryButton(
                    icon: Icons.travel_explore,
                    label: 'Travel',
                    selected: selectedCategory == 'Travel',
                    onTap: () {
                      setState(() {
                        selectedCategory = 'Travel';
                      });
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Friendly game at the park ⚽',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.calendar_today, color: Colors.grey),
                SizedBox(width: 8),
                Text('Apr 25', style: TextStyle(fontSize: 16)),
                SizedBox(width: 16),
                Icon(Icons.access_time, color: Colors.grey),
                SizedBox(width: 8),
                Text('6:00 PM', style: TextStyle(fontSize: 16)),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.grey),
                SizedBox(width: 8),
                Text('Central Park', style: TextStyle(fontSize: 16)),
                Spacer(),
                DropdownButton<String>(
                  value: 'Any',
                  items: ['Any', 'Option 1', 'Option 2']
                      .map((e) => DropdownMenuItem(child: Text(e), value: e))
                      .toList(),
                  onChanged: (v) {},
                ),
              ],
            ),
            SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(
                hintText: 'Approx age',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            Spacer(),
            Container(
              width: double.infinity,
              height: 54,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.orange[400]!, Colors.red[400]!],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  'Share Your Soop',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const CategoryButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: selected ? Colors.red[300] : Colors.grey[200],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              Icon(icon, color: selected ? Colors.white : Colors.grey),
              SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: selected ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
