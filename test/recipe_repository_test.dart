import 'package:flutter_test/flutter_test.dart';
import 'package:gastronome/data/recipe_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads all 14 country JSON files with valid recipes', () async {
    await RecipeRepository.instance.init();

    final repo = RecipeRepository.instance;
    expect(repo.isInitialized, isTrue);
    expect(repo.allRecipes.length, greaterThanOrEqualTo(213));

    for (final recipe in repo.allRecipes) {
      expect(recipe.name, isNotEmpty);
      expect(recipe.name, isNot('Coming Soon'));
      expect(
        RecipeRepository.categories,
        contains(recipe.category),
        reason: 'Invalid category "${recipe.category}" on "${recipe.name}"',
      );
      expect(recipe.desc, isNotEmpty);
      expect(recipe.fullRecipe, isNotEmpty);
    }

    // Morocco complete (36 recipes across all 5 categories)
    expect(repo.getCount('Morocco', 'Traditional Meals'), 13);
    expect(repo.getCount('Morocco', 'Salty Dishes'), 7);
    expect(repo.getCount('Morocco', 'Sweet Dishes'), 4);
    expect(repo.getCount('Morocco', 'Pastries'), 9);
    expect(repo.getCount('Morocco', 'Spicy Dishes'), 3);

    // France complete (42 recipes across all 5 categories)
    expect(repo.getCount('France', 'Traditional Meals'), 11);
    expect(repo.getCount('France', 'Salty Dishes'), 9);
    expect(repo.getCount('France', 'Sweet Dishes'), 7);
    expect(repo.getCount('France', 'Pastries'), 12);
    expect(repo.getCount('France', 'Spicy Dishes'), 3);

    // Italy complete (36 recipes across all 5 categories)
    expect(repo.getCount('Italy', 'Traditional Meals'), 10);
    expect(repo.getCount('Italy', 'Salty Dishes'), 6);
    expect(repo.getCount('Italy', 'Sweet Dishes'), 6);
    expect(repo.getCount('Italy', 'Pastries'), 10);
    expect(repo.getCount('Italy', 'Spicy Dishes'), 4);

    // Japan complete (29 recipes across all 5 categories)
    expect(repo.getCount('Japan', 'Traditional Meals'), 8);
    expect(repo.getCount('Japan', 'Salty Dishes'), 8);
    expect(repo.getCount('Japan', 'Sweet Dishes'), 6);
    expect(repo.getCount('Japan', 'Pastries'), 4);
    expect(repo.getCount('Japan', 'Spicy Dishes'), 3);

    // USA complete (32 recipes across all 5 categories)
    expect(repo.getCount('USA', 'Traditional Meals'), 11);
    expect(repo.getCount('USA', 'Salty Dishes'), 4);
    expect(repo.getCount('USA', 'Sweet Dishes'), 7);
    expect(repo.getCount('USA', 'Pastries'), 6);
    expect(repo.getCount('USA', 'Spicy Dishes'), 4);

    // Portugal complete (22 recipes across all 5 categories)
    expect(repo.getCount('Portugal', 'Traditional Meals'), 5);
    expect(repo.getCount('Portugal', 'Salty Dishes'), 4);
    expect(repo.getCount('Portugal', 'Sweet Dishes'), 6);
    expect(repo.getCount('Portugal', 'Pastries'), 4);
    expect(repo.getCount('Portugal', 'Spicy Dishes'), 3);

    // Canada complete (14 recipes)
    expect(repo.getCount('Canada', 'Traditional Meals'), 4);
    expect(repo.getCount('Canada', 'Salty Dishes'), 4);
    expect(repo.getCount('Canada', 'Sweet Dishes'), 3);
    expect(repo.getCount('Canada', 'Pastries'), 3);
    expect(repo.getCount('Canada', 'Spicy Dishes'), 0);

    // Spot checks across other countries
    expect(repo.getCount('Spain', 'Traditional Meals'), 0);

    // Search includes Portugal & England (previously missing)
    final pastelResults = repo.search('Pastel');
    expect(pastelResults.length, greaterThanOrEqualTo(2));
    expect(pastelResults.any((r) => r.country == 'Portugal'), isTrue);
  });
}
