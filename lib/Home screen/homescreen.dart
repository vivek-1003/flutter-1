import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List<BottomNavigationBarItem> get items => [
        const BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        const BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
        const BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ];

  int currentindex = 0;
  bool isfollowing= false;
  bool iskiled = false;
  int likecount = 120;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Screen"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notification_add),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: items,
        onTap: (index) {
          setState(() {
            currentindex = index;
          });
        },
        currentIndex: currentindex,
      ),
      body: Center(
        child: Container(
          width: 320.0,
          height: 340.0, 
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color.fromARGB(255, 234, 76, 40), Color.fromARGB(255, 50, 184, 218)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.black, width: 2),
          ),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.grey,
                  backgroundImage: AssetImage("assets/image/vivek.jpg"),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Vivek Sarkale",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const Text(
                  "Flutter Developer",
                  style: TextStyle(fontSize: 14, color: Colors.white70),
                ),
                const Spacer(),
                
                // --- Stats Row ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                    
                      _buildStatColumn("8", "post"),
                      _buildStatColumn("${ 544 + (isfollowing ? 1 : 0)}", "Followers"),
                      _buildStatColumn("450", "following"),
                    ],
                  ),
                   const Spacer(),
                
                // --- Interaction Row (Follow + Like) ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: (){
                        setState(() {
                          isfollowing = ! isfollowing;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:  isfollowing ? Colors.blue : Colors.blue,
                        foregroundColor:  isfollowing ? Colors.white24 : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide(color: Colors.white, width: 1),
                        ),
                        padding:  const EdgeInsets.symmetric(horizontal:  20 , vertical:  10),
                      ),
                      child: Text(isfollowing ? "Following" : "Follow", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400)),
                    ),
                    const SizedBox(width: 20),
                    GestureDetector(
                      onTap: (){
                        setState(() {
                          if (iskiled) {
                            likecount--;
                            iskiled = false;
                          } else {
                            likecount++;
                            iskiled = true;
                            
                          }
                        });

                      },
                      child: Column(
                        children: [
                          Icon(
                            iskiled ? Icons.favorite : Icons.favorite_border,
                            color: iskiled ? Colors.red : Colors.white,
                            size: 30,
                          ),
                          Text("$likecount", style: const TextStyle(fontSize: 16, color: Colors.white)),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper method to keep UI code clean
  Widget _buildStatColumn(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.white70)),
      ],
    );
  }
}