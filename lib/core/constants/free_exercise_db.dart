/// Base para imagens do dataset [yuhonas/free-exercise-db](https://github.com/yuhonas/free-exercise-db)
/// (domínio público). Cada exercício usa caminhos relativos `Pasta/0.jpg` e `Pasta/1.jpg`.
abstract final class FreeExerciseDb {
  static const imageBaseUrl =
      'https://raw.githubusercontent.com/yuhonas/free-exercise-db/main/exercises/';

  /// Ex.: `Barbell_Bench_Press_-_Medium_Grip/0.jpg`
  static Uri imageUri(String relativePath) {
    return Uri.parse('$imageBaseUrl$relativePath');
  }

  static List<Uri> animationPairUris(String folderId) {
    return [imageUri('$folderId/0.jpg'), imageUri('$folderId/1.jpg')];
  }
}
