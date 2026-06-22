// lib/widgets/widgets.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/article.dart';
import '../theme.dart';

// ── Eyebrow label (e.g. "BREAKING · ACADEMICS") ──────────────────────────────
class EyebrowLabel extends StatelessWidget {
  final String text;
  const EyebrowLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: GoogleFonts.inter(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.5,
        color: AppColors.accent,
      ),
    );
  }
}

// ── Article image placeholder ─────────────────────────────────────────────────
class ArticleImagePlaceholder extends StatelessWidget {
  final String colorHex;
  final double height;
  final String? caption;

  const ArticleImagePlaceholder({
    super.key,
    required this.colorHex,
    required this.height,
    this.caption,
  });

  Color _hexToColor(String hex) {
    return Color(int.parse('FF$hex', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    final base = _hexToColor(colorHex);
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [base, Color.lerp(base, Colors.black, 0.5)!],
        ),
        borderRadius: BorderRadius.circular(2),
      ),
      child: caption != null
          ? Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  caption!,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
              ),
            )
          : null,
    );
  }
}

// ── Byline ────────────────────────────────────────────────────────────────────
class BylineText extends StatelessWidget {
  final Article article;
  const BylineText(this.article, {super.key});

  String _timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    if (diff.inHours < 24) return '${diff.inHours} hr ago';
    if (diff.inDays == 1) return 'Yesterday';
    return '${diff.inDays} days ago';
  }

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: GoogleFonts.inter(fontSize: 11, color: AppColors.gray500),
        children: [
          TextSpan(
            text: 'By ',
          ),
          TextSpan(
            text: article.author,
            style: const TextStyle(
              color: AppColors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(text: '  ·  ${_timeAgo(article.publishedAt)}'),
          TextSpan(text: '  ·  ${article.readMinutes} min read'),
        ],
      ),
    );
  }
}

// ── Section divider label ─────────────────────────────────────────────────────
class SectionLabel extends StatelessWidget {
  final String label;
  const SectionLabel(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: 2, color: AppColors.black),
          const SizedBox(height: 6),
          Text(
            label.toUpperCase(),
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
              color: AppColors.black,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Lead story card ───────────────────────────────────────────────────────────
class LeadStoryCard extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;

  const LeadStoryCard({super.key, required this.article, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EyebrowLabel('Breaking · ${article.section}'),
            const SizedBox(height: 6),
            Text(
              article.title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            ArticleImagePlaceholder(
              colorHex: article.imageColor ?? '111111',
              height: 180,
              caption: 'Umma University · June 2026',
            ),
            const SizedBox(height: 8),
            Text(article.subtitle, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 8),
            BylineText(article),
            const SizedBox(height: 16),
            const Divider(),
          ],
        ),
      ),
    );
  }
}

// ── Compact story row (thumbnail right) ──────────────────────────────────────
class StoryRow extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;

  const StoryRow({super.key, required this.article, required this.onTap});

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

// ── Mini story (text only) ────────────────────────────────────────────────────
class MiniStoryTile extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;

  const MiniStoryTile({super.key, required this.article, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EyebrowLabel(article.section),
            const SizedBox(height: 3),
            Text(article.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 3),
            BylineText(article),
          ],
        ),
      ),
    );
  }
}

extension AlsoExtension<T> on T {
  T also(void Function(T) block) {
    block(this);
    return this;
  }
}
