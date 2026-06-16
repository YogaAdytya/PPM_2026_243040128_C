import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb; // Tambahkan ini untuk cek Web
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4C4D93),
          surface: const Color(0xFFF8F8FF),
        ),
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}

// =====================================================================
// 1. HALAMAN UTAMA (PROFILE PAGE)
// =====================================================================
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // --- Data State ---
  String name = 'Yoga Adytya P';
  String role = 'Mahasiswa Teknik Informatika';
  String tentang = 'Belajar Flutter!';
  String pendidikan = 'Teknik Informatika - Semester 6';
  String lokasi = 'Bandung, Jawa Barat';
  String kontak = 'Yogaadytya1605@gmail.com';
  List<String> skills = ['Flutter', 'Dart', 'Java', 'Python', 'Git'];
  String? profileImagePath;

  // --- Experience Data (Bonus) ---
  String expTitle = 'test';
  String expDesc = 'test';
  String? expImagePath;

  // HELPER PENTING: Untuk menampilkan gambar di Web & HP
  ImageProvider? _getImage(String? path) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else if (kIsWeb) {
      // Jika di Web, gunakan NetworkImage untuk path dari picker
      return NetworkImage(path);
    } else {
      // Jika di HP, gunakan FileImage
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black54),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text('Profil Saya', style: TextStyle(color: Colors.black87, fontSize: 18)),
        actions: [
          IconButton(icon: const Icon(Icons.search, color: Colors.black54), onPressed: () {}),
        ],
      ),
      drawer: _buildDrawer(theme),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Header Section
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.black12,
                    backgroundImage: _getImage(profileImagePath),
                    child: profileImagePath == null ? const Icon(Icons.person, size: 50, color: Colors.white) : null,
                  ),
                  const SizedBox(height: 12),
                  Text(name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 4),
                  Text(role, style: const TextStyle(fontSize: 13, color: Colors.black45)),
                ],
              ),
            ),
            const SizedBox(height: 30),
            // Stats Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatItem('12', 'Post'),
                _buildStatItem('128', 'Teman'),
                _buildStatItem('1.2K', 'Like'),
              ],
            ),
            const SizedBox(height: 25),
            // Info Cards
            _InfoTile(icon: Icons.info_outline, title: 'Tentang', content: tentang),
            _InfoTile(icon: Icons.school_outlined, title: 'Pendidikan', content: pendidikan),
            _InfoTile(icon: Icons.location_on_outlined, title: 'Lokasi', content: lokasi),
            _InfoTile(icon: Icons.email_outlined, title: 'Kontak', content: kontak),

            // Skills Section
            _buildSectionHeader(Icons.star_outline, 'Skills'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              child: Wrap(
                spacing: 8,
                runSpacing: 0,
                children: skills.map((s) => Chip(
                  label: Text(s, style: const TextStyle(fontSize: 12, color: Color(0xFF4C4D93))),
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFF4C4D93), width: 0.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                )).toList(),
              ),
            ),

            // Experience Section (Bonus)
            _buildSectionHeader(Icons.collections_bookmark_outlined, 'Pengalaman', trailing: '1'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4FF), // Warna background biru muda sesuai gambar
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: const Color(0xFFE0E1FF), width: 1),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 55,
                      height: 55,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        image: expImagePath != null ? DecorationImage(image: _getImage(expImagePath)!, fit: BoxFit.cover) : null,
                      ),
                      child: expImagePath == null ? const Icon(Icons.image_outlined, color: Colors.grey) : null,
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(expTitle, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87)),
                          const SizedBox(height: 4),
                          Text(expDesc, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => EditProfilePage(initialData: {
            'name': name, 'tentang': tentang, 'pendidikan': pendidikan, 'lokasi': lokasi, 'kontak': kontak, 'image': profileImagePath ?? ''
          })));
          if (result != null) {
            setState(() {
              name = result['name']; tentang = result['tentang']; pendidikan = result['pendidikan']; lokasi = result['lokasi']; kontak = result['kontak']; profileImagePath = result['image'] == '' ? null : result['image'];
            });
          }
        },
        icon: const Icon(Icons.edit, size: 18),
        label: const Text('Edit Profil'),
        backgroundColor: const Color(0xFFE8EAF6),
        foregroundColor: const Color(0xFF4C4D93),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.black38)),
      ],
    );
  }

  Widget _buildSectionHeader(IconData icon, String title, {String? trailing}) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 5),
      child: Row(
        children: [
          Icon(icon, size: 20, color: const Color(0xFF4C4D93)),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          if (trailing != null) ...[
            const Spacer(),
            CircleAvatar(radius: 9, backgroundColor: const Color(0xFFE8EAF6), child: Text(trailing, style: const TextStyle(fontSize: 10, color: Color(0xFF4C4D93)))),
          ]
        ],
      ),
    );
  }

  Widget _buildDrawer(ThemeData theme) {
    return Drawer(
      child: Column(
        children: [
          Container(width: double.infinity, padding: const EdgeInsets.all(25), color: const Color(0xFF8A8AFF), child: const SafeArea(child: Text('Menu Utama', style: TextStyle(color: Colors.white, fontSize: 20)))),
          ListTile(leading: const Icon(Icons.person_outline), title: const Text('Profil'), onTap: () => Navigator.pop(context)),
          ListTile(leading: const Icon(Icons.dashboard_outlined), title: const Text('Widget Gallery'), onTap: () {}),
          ListTile(
            leading: const Icon(Icons.note_add_outlined),
            title: const Text('Upload Pengalaman'),
            onTap: () async {
              Navigator.pop(context);
              final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => EditExperiencePage(initialTitle: expTitle, initialDesc: expDesc, initialImage: expImagePath)));
              if (result != null) setState(() { expTitle = result['title']; expDesc = result['desc']; expImagePath = result['image']; });
            },
          ),
          ListTile(leading: const Icon(Icons.settings_outlined), title: const Text('Pengaturan'), onTap: () {}),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;
  const _InfoTile({required this.icon, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black12, width: 0.5),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: const Color(0xFF4C4D93)),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)),
                const SizedBox(height: 2),
                Text(content, style: const TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================================
// EDIT PROFILE PAGE
// =====================================================================
class EditProfilePage extends StatefulWidget {
  final Map<String, String> initialData;
  const EditProfilePage({super.key, required this.initialData});
  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController nameCtrl, tentangCtrl, pendidikanCtrl, lokasiCtrl, kontakCtrl;
  String? imagePath;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: widget.initialData['name']);
    tentangCtrl = TextEditingController(text: widget.initialData['tentang']);
    pendidikanCtrl = TextEditingController(text: widget.initialData['pendidikan']);
    lokasiCtrl = TextEditingController(text: widget.initialData['lokasi']);
    kontakCtrl = TextEditingController(text: widget.initialData['kontak']);
    imagePath = widget.initialData['image'] == '' ? null : widget.initialData['image'];
  }

  Future<void> _pickImage() async {
    try {
      final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (picked != null) {
        setState(() {
          imagePath = picked.path;
        });
      }
    } catch (e) {
      print("Gagal mengambil foto: $e");
    }
  }

  // Gunakan fungsi helper yang sama
  ImageProvider? _getImage(String? path) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else if (kIsWeb) {
      return NetworkImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Edit Profil', style: TextStyle(fontSize: 18)),
        actions: [
          TextButton(
            onPressed: () => _saveData(),
            child: const Text('Simpan', style: TextStyle(color: Colors.black54)),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          children: [
            const Text('Foto Profil', style: TextStyle(color: Color(0xFF4C4D93), fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            GestureDetector(
              onTap: _pickImage,
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.black12,
                    backgroundImage: _getImage(imagePath),
                    child: imagePath == null ? const Icon(Icons.person, size: 60, color: Colors.white) : null,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: Color(0xFF8A8AFF), shape: BoxShape.circle),
                      child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: _pickImage,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.image_outlined, size: 16, color: Colors.black54),
                  SizedBox(width: 5),
                  Text('Ganti Foto dari Galeri', style: TextStyle(color: Colors.black54, fontSize: 13)),
                ],
              ),
            ),

            const SizedBox(height: 30),
            const Divider(color: Colors.black12),
            const SizedBox(height: 10),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Informasi Profil', style: TextStyle(color: Color(0xFF4C4D93), fontWeight: FontWeight.bold, fontSize: 14)),
            ),
            const SizedBox(height: 20),

            _buildEditField(nameCtrl, 'Nama Lengkap *', Icons.person_outline),
            _buildEditField(tentangCtrl, 'Bio / Tentang', Icons.info_outline, maxLines: 3),
            _buildEditField(pendidikanCtrl, 'Pendidikan', Icons.school_outlined),
            _buildEditField(lokasiCtrl, 'Lokasi', Icons.location_on_outlined),
            _buildEditField(kontakCtrl, 'Kontak', Icons.email_outlined),

            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => _saveData(),
              icon: const Icon(Icons.save, size: 18),
              label: const Text('Simpan Perubahan'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 45),
                backgroundColor: const Color(0xFF4C4D93),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  void _saveData() {
    Navigator.pop(context, {
      'name': nameCtrl.text,
      'tentang': tentangCtrl.text,
      'pendidikan': pendidikanCtrl.text,
      'lokasi': lokasiCtrl.text,
      'kontak': kontakCtrl.text,
      'image': imagePath ?? ''
    });
  }

  Widget _buildEditField(TextEditingController ctrl, String label, IconData icon, {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextField(
        controller: ctrl,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(fontSize: 13, color: Colors.black45),
          prefixIcon: Icon(icon, size: 20, color: Colors.black45),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Colors.black12)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Colors.black12)),
        ),
      ),
    );
  }
}

// =====================================================================
// EDIT EXPERIENCE PAGE
// =====================================================================
class EditExperiencePage extends StatefulWidget {
  final String initialTitle, initialDesc;
  final String? initialImage;
  const EditExperiencePage({super.key, required this.initialTitle, required this.initialDesc, this.initialImage});
  @override
  State<EditExperiencePage> createState() => _EditExperiencePageState();
}

class _EditExperiencePageState extends State<EditExperiencePage> {
  late TextEditingController titleCtrl, descCtrl;
  String? imagePath;
  @override
  void initState() {
    super.initState();
    titleCtrl = TextEditingController(text: widget.initialTitle);
    descCtrl = TextEditingController(text: widget.initialDesc);
    imagePath = widget.initialImage;
  }

  ImageProvider? _getImage(String? path) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else if (kIsWeb) {
      return NetworkImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Pengalaman')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: () async {
                final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
                if (picked != null) setState(() => imagePath = picked.path);
              },
              child: Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black12),
                  image: imagePath != null ? DecorationImage(image: _getImage(imagePath)!, fit: BoxFit.cover) : null,
                ),
                child: imagePath == null ? const Icon(Icons.add_a_photo_outlined, size: 40, color: Colors.grey) : null,
              ),
            ),
            const SizedBox(height: 20),
            TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Judul')),
            const SizedBox(height: 10),
            TextField(controller: descCtrl, maxLines: 3, decoration: const InputDecoration(labelText: 'Deskripsi')),
            const SizedBox(height: 30),
            ElevatedButton(onPressed: () => Navigator.pop(context, {'title': titleCtrl.text, 'desc': descCtrl.text, 'image': imagePath}), style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50), backgroundColor: const Color(0xFF4C4D93), foregroundColor: Colors.white), child: const Text('Simpan Pengalaman'))
          ],
        ),
      ),
    );
  }
}
