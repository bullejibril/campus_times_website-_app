// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/article.dart';
import '../models/data.dart';
import '../theme.dart';
import '../widgets/widgets.dart';
import 'article_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedSection = 0;

  void _openArticle(Article article) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ArticleScreen(article: article)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          // ── App bar ──────────────────────────────────────────────────
          _buildAppBar(),

          // ── Section nav ──────────────────────────────────────────────
          _buildSectionNav(),

          // ── Breaking banner ──────────────────────────────────────────
          _buildBreakingBanner(),

          // ── Feed ────────────────────────────────────────────────────
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => await Future.delayed(const Duration(seconds: 1)),
              color: AppColors.black,
              child: ListView(
                children: [
                  // Lead article
                  LeadStoryCard(
                    article: sampleArticles[0],
                    onTap: () => _openArticle(sampleArticles[0]),
                  ),

                  // Latest news section
                  const SectionLabel('Latest News'),
                  ...sampleArticles.skip(1).take(3).map((a) => Column(
                        children: [
                          StoryRowCard(article: a, onTap: () => _openArticle(a)),
                          const Divider(indent: 16, endIndent: 16),
                        ],
                      )),

                  // Events widget
                  _buildEventsWidget(),

                  // More stories
                  const SectionLabel('More from Campus'),
                  ...sampleArticles.skip(4).map((a) => Column(
                        children: [
                          MiniStoryTile(article: a, onTap: () => _openArticle(a)),
                          const Divider(indent: 16, endIndent: 16),
                        ],
                      )),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.black, width: 2)),
      ),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 4,
        left: 16,
        right: 16,
        bottom: 8,
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.menu, color: AppColors.black),
            onPressed: () {},
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          const Spacer(),
          Column(
            children: [
              Text(
                'Campus Times',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                  height: 1.1,
                ),
              ),
              Text(
                'UMMA UNIVERSITY',
                style: GoogleFonts.inter(
                  fontSize: 8,
                  letterSpacing: 2,
                  color: AppColors.gray500,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const Spacer(),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.search, color: AppColors.black),
                onPressed: _showSearch,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 36),
              ),
              IconButton(
                icon: const Icon(Icons.notifications_outlined, color: AppColors.black),
                onPressed: () {},
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 36),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionNav() {
    return Container(
      height: 40,
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.gray200, width: 0.5)),
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: navSections.length,
        itemBuilder: (_, i) {
          final selected = i == _selectedSection;
          return GestureDetector(
            onTap: () => setState(() => _selectedSection = i),
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: selected ? AppColors.black : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: Text(
                navSections[i],
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                  color: selected ? AppColors.black : AppColors.gray500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBreakingBanner() {
    return Container(
      color: AppColors.accent,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(2),
            ),
            child: Text(
              'BREAKING',
              style: GoogleFonts.inter(
                fontSize: 9,
                fontWeight: FontWeight.w800,
                color: AppColors.accent,
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'HELB disbursements for Semester 2 delayed — statement expected Friday',
              style: GoogleFonts.inter(
                fontSize: 12,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.white, size: 16),
        ],
      ),
    );
  }

  Widget _buildEventsWidget() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: 2, color: AppColors.black),
          const SizedBox(height: 6),
          Text(
            "TODAY'S EVENTS",
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 10),
          ...todayEvents.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 100,
                      child: Text(
                        e['time']!,
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.accent,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        e['title']!,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
          const Divider(),
        ],
      ),
    );
  }

  void _showSearch() {
    showSearch(context: context, delegate: _ArticleSearchDelegate());
  }
}

// ── Story row card with thumbnail ────────────────────────────────────────────
class StoryRowCard extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;
  const StoryRowCard({super.key, required this.article, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EyebrowLabel(article.section),
                  const SizedBox(height: 4),
                  Text(article.title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  BylineText(article),
                ],
              ),
            ),
            const SizedBox(width: 12),
            ArticleImagePlaceholder(
              colorHex: article.imageColor ?? '444444',
              height: 72,
            ).also((w) => SizedBox(width: 80, child: w)),
          ],
        ),
      ),
    );
  }
}

extension on Widget {
  Widget also(Widget Function(Widget) fn) => fn(this);
}

// ── Search delegate ───────────────────────────────────────────────────────────
class _ArticleSearchDelegate extends SearchDelegate<Article?> {
  @override
  String get searchFieldLabel => 'Search campus news…';

  @override
  ThemeData appBarTheme(BuildContext context) {
    return Theme.of(context).copyWith(
      appBarTheme: const AppBarTheme(backgroundColor: AppColors.white),
      inputDecorationTheme: const InputDecorationTheme(border: InputBorder.none),
    );
  }

  @override
  List<Widget> buildActions(BuildContext context) => [
        IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => query = '',
        )
      ];

  @override
  Widget buildLeading(BuildContext context) => IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => close(context, null),
      );

  @override
  Widget buildResults(BuildContext context) => _buildList();

  @override
  Widget buildSuggestions(BuildContext context) => _buildList();

  Widget _buildList() {
    final results = query.isEmpty
        ? sampleArticles
        : sampleArticles
            .where((a) =>
                a.title.toLowerCase().contains(query.toLowerCase()) ||
                a.section.toLowerCase().contains(query.toLowerCase()))
            .toList();

    return ListView.separated(
      itemCount: results.length,
      separatorBuilder: (_, __) => const Divider(indent: 16, endIndent: 16),
      itemBuilder: (context, i) {
        final a = results[i];
        return ListTile(
          title: Text(a.title,
              style: GoogleFonts.playfairDisplay(
                  fontSize: 15, fontWeight: FontWeight.w700)),
          subtitle: Text('${a.section} · ${a.author}',
              style: GoogleFonts.inter(fontSize: 12, color: AppColors.gray500)),
          onTap: () => close(context, a),
        );
      },
    );
  }
}
