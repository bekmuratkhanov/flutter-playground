/// Falling objects of the "French dessert collector" game.
enum DessertItem {
  baguette(
    label: 'Baguette',
    assetPath: 'assets/images/Baguette.png',
    score: 10,
    hpDelta: 0,
    timeBonus: 0,
    colorValue: 0xFFE3A857,
  ),
  macaron(
    label: 'Macaron',
    assetPath: 'assets/images/macaron.png',
    score: 20,
    hpDelta: 0,
    timeBonus: 0,
    colorValue: 0xFFF08DBD,
  ),
  puff(
    label: 'Puff',
    assetPath: 'assets/images/puff.png',
    score: 30,
    hpDelta: 0,
    timeBonus: 30,
    colorValue: 0xFFF6C76B,
  ),
  fishbone(
    label: 'Fishbone',
    assetPath: 'assets/images/fishbone.png',
    score: -20,
    hpDelta: -1,
    timeBonus: 0,
    colorValue: 0xFF7FA8C9,
  ),
  bone(
    label: 'Bone',
    assetPath: 'assets/images/bone.png',
    score: -10,
    hpDelta: 0,
    timeBonus: 0,
    colorValue: 0xFFCFC7BA,
  );

  const DessertItem({
    required this.label,
    required this.assetPath,
    required this.score,
    required this.hpDelta,
    required this.timeBonus,
    required this.colorValue,
  });

  final String label;
  final String assetPath;
  final int score;
  final int hpDelta;
  final int timeBonus;
  final int colorValue;

  String get effectText {
    final parts = <String>['${score >= 0 ? '+' : ''}$score'];
    if (hpDelta != 0) parts.add('$hpDelta HP');
    if (timeBonus != 0) parts.add('+${timeBonus}s');
    return parts.join(' / ');
  }
}
