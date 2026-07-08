void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "ข้อมูลผู้จัดทำ",
      home: const AboutPage(),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  Widget item(String title, String value) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ข้อมูลผู้จัดทำ"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [

              const CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage("assets/cat.jpg"),
              ),

              const SizedBox(height: 25),

              item("ชื่อ", "นายชัยวัฒน์ ไกรนิวร"),

              item("รหัสนักศึกษา", "6714421022"),

              item("สาขา", "เทคโนโลยีสารสนเทศ"),

              item("คณะ", "วิทยาการคอมพิวเตอร์"),

              item("มหาวิทยาลัย", "มหาวิทยาลัยราชภัฏรำไพพรรณี"),

              item("อีเมล", "6714421022@rbru.ac.th"),

              item("เบอร์โทร", "082-987-6325"),

              const SizedBox(height: 20),

              const Text(
                "Web Programming Assignment",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.deepPurple,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}