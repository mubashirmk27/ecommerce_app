class EmbeddedVideo {
  final int id;
  final String embeddedUrl;
  final String time;
  final bool isAutoplay;
  final int priority;

  EmbeddedVideo({
    required this.id,
    required this.embeddedUrl,
    required this.time,
    required this.isAutoplay,
    required this.priority,
  });

  // Factory method to create from JSON
  factory EmbeddedVideo.fromJson(Map<String, dynamic> json) {
    String embeddedUrl = json['embedded_url'] as String;
    
    // Convert YouTube watch URL to embed URL if needed
    if (embeddedUrl.contains('youtube.com/watch')) {
      embeddedUrl = embeddedUrl.replaceAll('youtube.com/watch?v=', 'youtube.com/embed/');
    }
    
    // Remove any extra parameters for embed URL
    if (embeddedUrl.contains('&')) {
      embeddedUrl = embeddedUrl.substring(0, embeddedUrl.indexOf('&'));
    }

    return EmbeddedVideo(
      id: json['id'] as int,
      embeddedUrl: embeddedUrl,
      time: json['time'] as String,
      isAutoplay: json['is_autoplay'] as bool,
      priority: json['priority'] as int,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'embedded_url': embeddedUrl,
      'time': time,
      'is_autoplay': isAutoplay,
      'priority': priority,
    };
  }
}