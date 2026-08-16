class Country {
  final String name;
  final String flag;
  final String code;
  final String backgroundImage;
  final int mealCount;

  const Country({
    required this.name,
    required this.flag,
    required this.code,
    required this.backgroundImage,
    this.mealCount = 0,
  });

  factory Country.fromApi(String apiName, {int mealCount = 0}) {
    return Country(
      name: apiName,
      flag: _getFlagEmoji(apiName),
      code: apiName.toLowerCase(),
      backgroundImage: _getBackgroundImage(apiName),
      mealCount: mealCount,
    );
  }

  /// Create a copy with updated meal count
  Country copyWith({int? mealCount}) {
    return Country(
      name: name,
      flag: flag,
      code: code,
      backgroundImage: backgroundImage,
      mealCount: mealCount ?? this.mealCount,
    );
  }

  @override
  String toString() => 'Country(name: $name, meals: $mealCount)';
}

String _getFlagEmoji(String area) {
  const flags = {
    'American': '🇺🇸',
    'British': '🇬🇧',
    'Canadian': '🇨🇦',
    'Chinese': '🇨🇳',
    'Croatian': '🇭🇷',
    'Dutch': '🇳🇱',
    'Egyptian': '🇪🇬',
    'Filipino': '🇵🇭',
    'French': '🇫🇷',
    'Greek': '🇬🇷',
    'Indian': '🇮🇳',
    'Irish': '🇮🇪',
    'Italian': '🇮🇹',
    'Jamaican': '🇯🇲',
    'Japanese': '🇯🇵',
    'Kenyan': '🇰🇪',
    'Malaysian': '🇲🇾',
    'Mexican': '🇲🇽',
    'Moroccan': '🇲🇦',
    'Polish': '🇵🇱',
    'Portuguese': '🇵🇹',
    'Russian': '🇷🇺',
    'Spanish': '🇪🇸',
    'Thai': '🇹🇭',
    'Tunisian': '🇹🇳',
    'Turkish': '🇹🇷',
    'Ukrainian': '🇺🇦',
    'Vietnamese': '🇻🇳',
    'Uruguayan': '🇺🇾',
  };
  return flags[area] ?? '🍽️';
}

String _getBackgroundImage(String area) {
  const images = {
    'American':
        'https://images.unsplash.com/photo-1550547660-d9450f859349?w=400',
    'British':
        'https://images.unsplash.com/photo-1544025162-d76694265947?w=400',
    'Canadian':
        'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=400',
    'Chinese':
        'https://images.unsplash.com/photo-1585032226651-759b368d7246?w=400',
    'Croatian':
        'https://images.unsplash.com/photo-1544025162-d76694265947?w=400',
    'Dutch':
        'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=400',
    'Egyptian':
        'https://images.unsplash.com/photo-1541518763669-27fef04b14ea?w=400',
    'French': 'https://images.unsplash.com/photo-1560717845-968823efbee1?w=400',
    'Greek': 'https://images.unsplash.com/photo-1544510808-91bcbee1df55?w=400',
    'Indian':
        'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=400',
    'Irish':
        'https://images.unsplash.com/photo-1600891964092-4316c288032e?w=400',
    'Italian':
        'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400',
    'Jamaican':
        'https://images.unsplash.com/photo-1512058564366-18510be2db19?w=400',
    'Japanese':
        'https://images.unsplash.com/photo-1553621042-f6e147245754?w=400',
    'Kenyan':
        'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=400',
    'Malaysian':
        'https://images.unsplash.com/photo-1569562211093-4ed0d0758f12?w=400',
    'Mexican':
        'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?w=400',
    'Moroccan':
        'https://images.unsplash.com/photo-1541518763669-27fef04b14ea?w=400',
    'Polish': 'https://images.unsplash.com/photo-1547660078-8b7cd0a76ed4?w=400',
    'Portuguese':
        'https://images.unsplash.com/photo-1544025162-d76694265947?w=400',
    'Russian':
        'https://images.unsplash.com/photo-1547660078-8b7cd0a76ed4?w=400',
    'Spanish':
        'https://images.unsplash.com/photo-1515443961218-a51367888e4b?w=400',
    'Thai': 'https://images.unsplash.com/photo-1559314809-0d155014e29e?w=400',
    'Tunisian':
        'https://images.unsplash.com/photo-1541518763669-27fef04b14ea?w=400',
    'Turkish':
        'https://images.unsplash.com/photo-1561651823-34feb02250e4?w=400',
    'Vietnamese':
        'https://images.unsplash.com/photo-1583224944844-5b268c057b72?w=400',
  };
  return images[area] ??
      'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=400';
}
