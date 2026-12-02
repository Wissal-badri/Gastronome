import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gastronome/theme/app_theme.dart';
import 'package:gastronome/screens/country_screen.dart';
import 'package:gastronome/data/recipe_repository.dart';

class CategoryScreen extends StatelessWidget {
  final String categoryName;
  final String categoryId;

  const CategoryScreen({
    super.key,
    required this.categoryName,
    required this.categoryId,
  });

  @override
  Widget build(BuildContext context) {
    final countries = RecipeRepository.countries;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          categoryName.toUpperCase(),
          style: GoogleFonts.cinzel(
            color: AppTheme.champagneGold,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: AppTheme.deepCharcoal),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.85,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: countries.length,
        itemBuilder: (context, index) {
          final country = countries[index];
          final displayTitle = "${country.name} $categoryName";
          final count = RecipeRepository.instance.getCount(
            country.name,
            categoryName,
          );

          return CountryCard(
            title: displayTitle,
            countryName: country.name,
            recipeCount: count,
            flagEmoji: country.flag,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CountryScreen(
                    countryName: country.name,
                    categoryName: categoryName,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class CountryCard extends StatelessWidget {
  final String title;
  final String countryName;
  final int recipeCount;
  final String flagEmoji;
  final VoidCallback onTap;

  const CountryCard({
    super.key,
    required this.title,
    required this.countryName,
    required this.recipeCount,
    required this.flagEmoji,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.warmIvory,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.champagneGold.withOpacity(0.5)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Flag Display
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppTheme.deepCharcoal.withOpacity(0.05),
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.champagneGold.withOpacity(0.3)),
              ),
              child: Center(
                child: Text(
                  flagEmoji,
                  style: const TextStyle(fontSize: 30),
                ),
              ),
            ),
            const SizedBox(height: 8),

             // Recipe Count
            Text(
              "$recipeCount Recipes",
              style: GoogleFonts.lato(
                fontSize: 12,
                color: AppTheme.richEspresso.withOpacity(0.6),
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),
            
            // Text: "Morocco Pastries"
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                title, 
                textAlign: TextAlign.center,
                style: GoogleFonts.playfairDisplay(
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepCharcoal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
