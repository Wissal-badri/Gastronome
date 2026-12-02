import 'package:flutter_test/flutter_test.dart';
import 'package:gastronome/data/recipe_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads all 14 country JSON files with valid recipes', () async {
    await RecipeRepository.instance.init();

    final repo = RecipeRepository.instance;
    expect(repo.isInitialized, isTrue);
    expect(repo.allRecipes.length, greaterThanOrEqualTo(73));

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

    // Spot checks across countries & categories
    expect(repo.getCount('Morocco', 'Traditional Meals'), 7);
    expect(repo.getCount('France', 'Pastries'), 6);
    expect(repo.getCount('Portugal', 'Sweet Dishes'), 4);
    expect(repo.getCount('Spain', 'Traditional Meals'), 0);

    // Search includes Portugal & England (previously missing)
    final pastelResults = repo.search('Pastel');
    expect(pastelResults.length, greaterThanOrEqualTo(2));
    expect(pastelResults.any((r) => r.country == 'Portugal'), isTrue);
  });
}
