// lib/screens/search_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/data.dart';
import '../theme.dart';
import '../widgets/widgets.dart';
import 'article_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final results = _query.isEmpty
        ? sampleArticles
        : sampleArticles
            .where((a) =>
                a.title.toLowerCase().contains(_query) ||
                a.section.toLowerCase().contains(_query))
            .toList();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: TextField(
          controller: _controller,
          autofocus: true,
          onChanged: (v) => setState(() => _query = v.toLowerCase()),
          decoration: InputDecoration(
            hintText: 'Search campus news…',
            hintStyle: GoogleFonts.inter(color: AppColors.gray500),
            border: InputBorder.none,
          ),
          style: GoogleFonts.inter(fontSize: 15, color: AppColors.black),
        ),
        actions: [
          if (_query.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.close, color: AppColors.black),
              onPressed: () {
                _controller.clear();
                setState(() => _query = '');
              },
            ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),
      body: ListView.separated(
        itemCount: results.length,
        separatorBuilder: (_, __) => const Divider(indent: 16, endIndent: 16),
        itemBuilder: (context, i) {
          final a = results[i];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            title: Text(a.title,
                style: GoogleFonts.playfairDisplay(
                    fontSize: 15, fontWeight: FontWeight.w700)),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text('${a.section} · ${a.author}',
                  style: GoogleFonts.inter(fontSize: 12, color: AppColors.gray500)),
            ),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ArticleScreen(article: a)),
            ),
          );
        },
      ),
    );
  }
}

// ── Saved screen ─────────────────────────────────────────────────────────────
class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text('Saved',
            style: GoogleFonts.playfairDisplay(
                fontSize: 22, fontWeight: FontWeight.w700)),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.bookmark_outline, size: 48, color: AppColors.gray200),
            const SizedBox(height: 16),
            Text('No saved articles yet',
                style: GoogleFonts.playfairDisplay(
                    fontSize: 18, color: AppColors.gray500)),
            const SizedBox(height: 8),
            Text('Tap the bookmark icon on any article to save it.',
                style: GoogleFonts.inter(fontSize: 13, color: AppColors.gray500),
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

// ── Profile screen ────────────────────────────────────────────────────────────
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text('My Account',
            style: GoogleFonts.playfairDisplay(
                fontSize: 22, fontWeight: FontWeight.w700)),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),
      body: ListView(
        children: [
          // Avatar
          const SizedBox(height: 24),
          Center(
            child: CircleAvatar(
              radius: 40,
              backgroundColor: AppColors.black,
              child: Text('AJ',
                  style: GoogleFonts.inter(
                      fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.white)),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text('Aden Jibril',
                style: GoogleFonts.playfairDisplay(
                    fontSize: 20, fontWeight: FontWeight.w700)),
          ),
          Center(
            child: Text('BSCS/2023/51291 · Computer Science',
                style: GoogleFonts.inter(fontSize: 13, color: AppColors.gray500)),
          ),
          const SizedBox(height: 24),
          const Divider(),

          // Settings tiles
          _tile(Icons.person_outline, 'Edit Profile'),
          _tile(Icons.notifications_outlined, 'Notification Preferences'),
          _tile(Icons.article_outlined, 'My Submissions'),
          _tile(Icons.palette_outlined, 'Appearance'),
          const Divider(),
          _tile(Icons.info_outline, 'About Campus Times'),
          _tile(Icons.mail_outline, 'Contact the Editors'),
          _tile(Icons.logout, 'Log Out', color: AppColors.accent),
          const SizedBox(height: 32),
          Center(
            child: Text('Campus Times v1.0.0 · Umma University',
                style: GoogleFonts.inter(fontSize: 11, color: AppColors.gray500)),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _tile(IconData icon, String label, {Color? color}) {
    final c = color ?? AppColors.black;
    return ListTile(
      leading: Icon(icon, color: c, size: 22),
      title: Text(label,
          style: GoogleFonts.inter(fontSize: 14, color: c, fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, color: AppColors.gray200),
      onTap: () {},
    );
  }
}
