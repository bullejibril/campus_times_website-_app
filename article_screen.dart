// lib/screens/article_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/article.dart';
import '../theme.dart';
import '../widgets/widgets.dart';

class ArticleScreen extends StatelessWidget {
  final Article article;
  const ArticleScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
        slivers: [
          // App bar
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.white,
            surfaceTintColor: AppColors.white,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.black),
              onPressed: () => Navigator.of(context).pop(),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.bookmark_outline, color: AppColors.black),
                onPressed: () {},
                tooltip: 'Save article',
              ),
              IconButton(
                icon: const Icon(Icons.share_outlined, color: AppColors.black),
                onPressed: () {},
                tooltip: 'Share',
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(height: 1, color: AppColors.gray200),
            ),
          ),

          // Article content
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EyebrowLabel('Breaking · ${article.section}'),
                      const SizedBox(height: 10),
                      Text(
                        article.title,
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        article.subtitle,
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          color: AppColors.gray700,
                          height: 1.55,
                        ),
                      ),
                      const SizedBox(height: 14),
                      BylineText(article),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),

                // Hero image
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ArticleImagePlaceholder(
                    colorHex: article.imageColor ?? '111111',
                    height: 220,
                    caption: 'Umma University · Campus Times',
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 6, 20, 20),
                  child: Text(
                    'Photo: Campus Times / Umma University Communications',
                    style: GoogleFonts.inter(fontSize: 10, color: AppColors.gray500),
                  ),
                ),

                // Divider
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Divider(color: AppColors.gray200),
                ),
                const SizedBox(height: 16),

                // Body text
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
                  child: _buildBody(context, article.body),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context, String body) {
    final paragraphs = body.split('\n\n').where((p) => p.trim().isNotEmpty).toList();
    final widgets = <Widget>[];

    for (int i = 0; i < paragraphs.length; i++) {
      if (i == 0) {
        // First paragraph with drop-cap effect via RichText
        final para = paragraphs[0].trim();
        final firstChar = para[0];
        final rest = para.substring(1);
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: RichText(
              text: TextSpan(
                children: [
                  WidgetSpan(
                    child: Text(
                      firstChar,
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 64,
                        fontWeight: FontWeight.w700,
                        height: 0.85,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                  TextSpan(
                    text: rest,
                    style: GoogleFonts.lora(
                      fontSize: 17,
                      height: 1.7,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      } else {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Text(
              paragraphs[i].trim(),
              style: GoogleFonts.lora(fontSize: 17, height: 1.7, color: AppColors.black),
            ),
          ),
        );
      }
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: widgets);
  }
}
