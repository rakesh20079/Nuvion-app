import 'dart:io';

void main() {
  final dir = Directory('lib');
  final files = dir.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'));

  final replacements = {
    '0xFFFFF7EC': '0xFFE0E5EC', // Background
    '0xFFE5DED0': '0xFFA3B1C6', // Dark Shadow
    '0xFFF26B1D': '0xFF5A67D8', // Primary
    '0xFF2E9F52': '0xFF48BB78', // Secondary
    '0xFFF2C84B': '0xFFA0AEC0', // Tertiary
    '0xFF1F2421': '0xFF1A202C', // Dark Text
    '0xFF7B7E7F': '0xFF718096', // Light Text
    '0xFF1F6E43': '0xFF2F855A', // Dark Green
    '0xFFD6453C': '0xFFE53E3E', // Red
  };

  for (var file in files) {
    var content = file.readAsStringSync();
    var changed = false;
    for (var entry in replacements.entries) {
      if (content.contains(entry.key)) {
        content = content.replaceAll(entry.key, entry.value);
        changed = true;
      }
    }
    if (changed) {
      file.writeAsStringSync(content);
      print('Updated ${file.path}');
    }
  }
}
