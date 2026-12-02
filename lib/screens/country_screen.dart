import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gastronome/theme/app_theme.dart';
import 'package:gastronome/screens/dish_detail_screen.dart';
import 'package:gastronome/data/recipe_repository.dart';

class CountryScreen extends StatelessWidget {
  final String countryName;
  final String categoryName;

  const CountryScreen({
    super.key,
    required this.countryName,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    final dishes = RecipeRepository.instance.getRecipes(
      countryName,
      categoryName,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "$countryName $categoryName".toUpperCase(),
          style: GoogleFonts.cinzel(
            color: AppTheme.champagneGold,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: AppTheme.deepCharcoal),
      ),
      body: dishes.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.restaurant_menu,
                      size: 56,
                      color: AppTheme.champagneGold.withOpacity(0.7),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Coming Soon",
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                        color: AppTheme.deepCharcoal,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "We are working on adding delicious $categoryName for $countryName!",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.lato(
                        fontSize: 15,
                        color: AppTheme.richEspresso.withOpacity(0.75),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: dishes.length,
              itemBuilder: (context, index) {
                final dish = dishes[index];
                return DishCard(
                  name: dish.name,
                  description: dish.desc,
                  imagePath: dish.image,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DishDetailScreen(
                          title: dish.name,
                          description: dish.desc,
                          imagePath: dish.image,
                          recipeDetails: dish.fullRecipe.isNotEmpty
                              ? dish.fullRecipe
                              : "Recipe details coming soon...",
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

class DishCard extends StatelessWidget {
  final String name;
  final String description;
  final String? imagePath;
  final VoidCallback onTap;

  const DishCard({
    super.key,
    required this.name,
    required this.description,
    this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: 130, // Increased height to prevent overflow
          decoration: BoxDecoration(
            color: AppTheme.richEspresso.withOpacity(0.7), 
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.champagneGold.withOpacity(0.6), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              // Image Placeholder or Asset (Left)
              Container(
                width: 120,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.2),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                  ),
                  image: imagePath != null && imagePath!.isNotEmpty ? DecorationImage(
                    image: AssetImage(imagePath!),
                    fit: BoxFit.cover,
                  ) : null,
                ),
                child: (imagePath == null || imagePath!.isEmpty)
                  ? const Icon(Icons.restaurant, color: Colors.white24, size: 40)
                  : null,
              ),
              
              // Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12), // Reduced padding
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        name,
                        style: GoogleFonts.playfairDisplay(
                          color: AppTheme.warmIvory,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Expanded( // Use Expanded to let description take available space
                        child: Text(
                          description,
                          style: GoogleFonts.lato(
                            color: AppTheme.warmIvory.withOpacity(0.7),
                            fontSize: 12,
                          ),
                          maxLines: 3, // Allow up to 3 lines
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "DISCOVER MORE ›",
                            style: GoogleFonts.lato(
                              color: AppTheme.champagneGold,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
