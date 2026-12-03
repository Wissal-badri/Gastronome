import 'package:flutter_test/flutter_test.dart';
import 'package:gastronome/data/recipe_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads all 14 country JSON files with valid recipes', () async {
    await RecipeRepository.instance.init();

    final repo = RecipeRepository.instance;
    expect(repo.isInitialized, isTrue);
    expect(repo.allRecipes.length, greaterThanOrEqualTo(95));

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

    // Spot checks across other countries
    expect(repo.getCount('France', 'Pastries'), 6);
    expect(repo.getCount('Portugal', 'Sweet Dishes'), 4);
    expect(repo.getCount('Spain', 'Traditional Meals'), 0);

    // Search includes Portugal & England (previously missing)
    final pastelResults = repo.search('Pastel');
    expect(pastelResults.length, greaterThanOrEqualTo(2));
    expect(pastelResults.any((r) => r.country == 'Portugal'), isTrue);
  });
}
