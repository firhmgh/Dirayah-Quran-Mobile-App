class PreBismillah {
  final String arab;
  final String translation;
  final String audioUrl;

  PreBismillah({
    required this.arab,
    required this.translation,
    this.audioUrl = '',
  });

  factory PreBismillah.fromMap(Map<String, dynamic> map) {
    return PreBismillah(
      arab: map['text']?['arab'] ?? '',
      translation: map['translation']?['id'] ?? '',
      audioUrl: map['audio']?['primary'] ?? '',
    );
  }
}
