/// Position constants for handball.
class HandballPosition {
  static const String goalkeeper = 'GK';
  static const String leftWing = 'LW';
  static const String leftBack = 'LB';
  static const String centreBack = 'CB';
  static const String rightBack = 'RB';
  static const String rightWing = 'RW';
  static const String pivot = 'PV';

  static const List<String> all = [
    goalkeeper, leftWing, leftBack, centreBack, rightBack, rightWing, pivot,
  ];

  static String label(String pos) => switch (pos) {
    'GK' => 'Torwart',
    'LW' => 'Linksaußen',
    'LB' => 'Rückraum Links',
    'CB' => 'Rückraum Mitte',
    'RB' => 'Rückraum Rechts',
    'RW' => 'Rechtsaußen',
    'PV' => 'Kreisläufer',
    _ => pos,
  };
}

/// Shot result types.
class ShotResult {
  static const String goal = 'goal';
  static const String save = 'save';
  static const String miss = 'miss';
  static const String post = 'post';
  static const String block = 'block';

  static const List<String> all = [goal, save, miss, post, block];

  static String label(String result) => switch (result) {
    'goal' => 'Tor',
    'save' => 'Gehalten',
    'miss' => 'Daneben',
    'post' => 'Pfosten',
    'block' => 'Geblockt',
    _ => result,
  };
}

/// Shot type classification.
class ShotType {
  static const String standing = 'standing';
  static const String jump = 'jump';
  static const String spin = 'spin';
  static const String hip = 'hip';
  static const String penalty = 'penalty';
  static const String fastBreak = 'fast_break';
  static const String counter = 'counter';

  static const List<String> all = [
    standing, jump, spin, hip, penalty, fastBreak, counter,
  ];

  static String label(String type) => switch (type) {
    'standing' => 'Standwurf',
    'jump' => 'Sprungwurf',
    'spin' => 'Dreher',
    'hip' => 'Hüftwurf',
    'penalty' => '7-Meter',
    'fast_break' => 'Tempogegenstoß',
    'counter' => 'Gegenstoß',
    _ => type,
  };
}
