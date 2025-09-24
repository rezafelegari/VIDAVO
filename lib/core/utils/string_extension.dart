/// StringExtensions.
extension StringExtensions on String {
  /// ToLabelCase.
  String toLabelCase() {
    final Set<String> exceptions = <String>{
      'of',
      'in',
      'on',
      'at',
      'to',
      'for',
    };
    final List<String> words = split('_');
    return words
        .asMap()
        .entries
        .map((MapEntry<int, String> entry) {
          final int i = entry.key;
          final String word = entry.value;
          if (word.isEmpty) {
            return '';
          }
          if (i > 0 && exceptions.contains(word)) {
            return word; // keep lowercase
          }
          return word[0].toUpperCase() + word.substring(1);
        })
        .join(' ');
  }
}
