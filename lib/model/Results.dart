/// article_id : "b9165e5e409cd9c608255eb140139279"
/// link : "https://economictimes.indiatimes.com/markets/stocks/news/sensex-nifty-hit-new-highs-as-d-street-cheers-q2-gdp-print-banking-index-scales-60k-level/articleshow/125684732.cms"
/// title : "Sensex, Nifty hit new highs as D-Street cheers Q2 GDP print; banking index scales 60K level"
/// description : "India's benchmark indices, Nifty and Sensex, surged to fresh all-time highs, propelled by a stronger-than-expected 8.2% GDP growth in the second quarter. Nifty Bank also hit a record, with broad market gains reflecting renewed confidence in domestic demand amidst uneven global cues."
/// content : "ONLY AVAILABLE IN PAID PLANS"
/// keywords : ["sensex at record high","hcl tech","q2 gdp growth","titan company","ril","nifty bank","bharti airtel","bel","bajaj finance","nifty","nifty record high","sbi","hdfc bank","infosys","tata motors passenger vehicles","sensex","itc","icici bank","india stock market","tata steel"]
/// creator : ["ETMarkets.com"]
/// language : "english"
/// country : ["india"]
/// category : ["top","business"]
/// datatype : "news"
/// pubDate : "2025-11-30 22:34:49"
/// pubDateTZ : "UTC"
/// image_url : "https://img.etimg.com/photo/118783427.cms"
/// video_url : null
/// source_id : "economictimes_indiatimes"
/// source_name : "The Economic Times"
/// source_priority : 231
/// source_url : "https://economictimes.indiatimes.com"
/// source_icon : "https://n.bytvi.com/economictimes_indiatimes.png"
/// sentiment : "ONLY AVAILABLE IN PROFESSIONAL AND CORPORATE PLANS"
/// sentiment_stats : "ONLY AVAILABLE IN PROFESSIONAL AND CORPORATE PLANS"
/// ai_tag : "ONLY AVAILABLE IN PROFESSIONAL AND CORPORATE PLANS"
/// ai_region : "ONLY AVAILABLE IN CORPORATE PLANS"
/// ai_org : "ONLY AVAILABLE IN CORPORATE PLANS"
/// ai_summary : "ONLY AVAILABLE IN PAID PLANS"
/// duplicate : false

class Results {
  Results({
      String? articleId, 
      String? link, 
      String? title, 
      String? description, 
      String? content, 
      List<String>? keywords, 
      List<String>? creator, 
      String? language, 
      List<String>? country, 
      List<String>? category, 
      String? datatype, 
      String? pubDate, 
      String? pubDateTZ, 
      String? imageUrl, 
      dynamic videoUrl, 
      String? sourceId, 
      String? sourceName, 
      num? sourcePriority, 
      String? sourceUrl, 
      String? sourceIcon, 
      String? sentiment, 
      String? sentimentStats, 
      String? aiTag, 
      String? aiRegion, 
      String? aiOrg, 
      String? aiSummary, 
      bool? duplicate,}){
    _articleId = articleId;
    _link = link;
    _title = title;
    _description = description;
    _content = content;
    _keywords = keywords;
    _creator = creator;
    _language = language;
    _country = country;
    _category = category;
    _datatype = datatype;
    _pubDate = pubDate;
    _pubDateTZ = pubDateTZ;
    _imageUrl = imageUrl;
    _videoUrl = videoUrl;
    _sourceId = sourceId;
    _sourceName = sourceName;
    _sourcePriority = sourcePriority;
    _sourceUrl = sourceUrl;
    _sourceIcon = sourceIcon;
    _sentiment = sentiment;
    _sentimentStats = sentimentStats;
    _aiTag = aiTag;
    _aiRegion = aiRegion;
    _aiOrg = aiOrg;
    _aiSummary = aiSummary;
    _duplicate = duplicate;
}

  Results.fromJson(dynamic json) {
    _articleId = json['article_id'];
    _link = json['link'];
    _title = json['title'];
    _description = json['description'];
    _content = json['content'];
    _keywords = json['keywords'] != null ? json['keywords'].cast<String>() : [];
    _creator = json['creator'] != null ? json['creator'].cast<String>() : [];
    _language = json['language'];
    _country = json['country'] != null ? json['country'].cast<String>() : [];
    _category = json['category'] != null ? json['category'].cast<String>() : [];
    _datatype = json['datatype'];
    _pubDate = json['pubDate'];
    _pubDateTZ = json['pubDateTZ'];
    _imageUrl = json['image_url'];
    _videoUrl = json['video_url'];
    _sourceId = json['source_id'];
    _sourceName = json['source_name'];
    _sourcePriority = json['source_priority'];
    _sourceUrl = json['source_url'];
    _sourceIcon = json['source_icon'];
    _sentiment = json['sentiment'];
    _sentimentStats = json['sentiment_stats'];
    _aiTag = json['ai_tag'];
    _aiRegion = json['ai_region'];
    _aiOrg = json['ai_org'];
    _aiSummary = json['ai_summary'];
    _duplicate = json['duplicate'];
  }
  String? _articleId;
  String? _link;
  String? _title;
  String? _description;
  String? _content;
  List<String>? _keywords;
  List<String>? _creator;
  String? _language;
  List<String>? _country;
  List<String>? _category;
  String? _datatype;
  String? _pubDate;
  String? _pubDateTZ;
  String? _imageUrl;
  dynamic _videoUrl;
  String? _sourceId;
  String? _sourceName;
  num? _sourcePriority;
  String? _sourceUrl;
  String? _sourceIcon;
  String? _sentiment;
  String? _sentimentStats;
  String? _aiTag;
  String? _aiRegion;
  String? _aiOrg;
  String? _aiSummary;
  bool? _duplicate;
Results copyWith({  String? articleId,
  String? link,
  String? title,
  String? description,
  String? content,
  List<String>? keywords,
  List<String>? creator,
  String? language,
  List<String>? country,
  List<String>? category,
  String? datatype,
  String? pubDate,
  String? pubDateTZ,
  String? imageUrl,
  dynamic videoUrl,
  String? sourceId,
  String? sourceName,
  num? sourcePriority,
  String? sourceUrl,
  String? sourceIcon,
  String? sentiment,
  String? sentimentStats,
  String? aiTag,
  String? aiRegion,
  String? aiOrg,
  String? aiSummary,
  bool? duplicate,
}) => Results(  articleId: articleId ?? _articleId,
  link: link ?? _link,
  title: title ?? _title,
  description: description ?? _description,
  content: content ?? _content,
  keywords: keywords ?? _keywords,
  creator: creator ?? _creator,
  language: language ?? _language,
  country: country ?? _country,
  category: category ?? _category,
  datatype: datatype ?? _datatype,
  pubDate: pubDate ?? _pubDate,
  pubDateTZ: pubDateTZ ?? _pubDateTZ,
  imageUrl: imageUrl ?? _imageUrl,
  videoUrl: videoUrl ?? _videoUrl,
  sourceId: sourceId ?? _sourceId,
  sourceName: sourceName ?? _sourceName,
  sourcePriority: sourcePriority ?? _sourcePriority,
  sourceUrl: sourceUrl ?? _sourceUrl,
  sourceIcon: sourceIcon ?? _sourceIcon,
  sentiment: sentiment ?? _sentiment,
  sentimentStats: sentimentStats ?? _sentimentStats,
  aiTag: aiTag ?? _aiTag,
  aiRegion: aiRegion ?? _aiRegion,
  aiOrg: aiOrg ?? _aiOrg,
  aiSummary: aiSummary ?? _aiSummary,
  duplicate: duplicate ?? _duplicate,
);
  String? get articleId => _articleId;
  String? get link => _link;
  String? get title => _title;
  String? get description => _description;
  String? get content => _content;
  List<String>? get keywords => _keywords;
  List<String>? get creator => _creator;
  String? get language => _language;
  List<String>? get country => _country;
  List<String>? get category => _category;
  String? get datatype => _datatype;
  String? get pubDate => _pubDate;
  String? get pubDateTZ => _pubDateTZ;
  String? get imageUrl => _imageUrl;
  dynamic get videoUrl => _videoUrl;
  String? get sourceId => _sourceId;
  String? get sourceName => _sourceName;
  num? get sourcePriority => _sourcePriority;
  String? get sourceUrl => _sourceUrl;
  String? get sourceIcon => _sourceIcon;
  String? get sentiment => _sentiment;
  String? get sentimentStats => _sentimentStats;
  String? get aiTag => _aiTag;
  String? get aiRegion => _aiRegion;
  String? get aiOrg => _aiOrg;
  String? get aiSummary => _aiSummary;
  bool? get duplicate => _duplicate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['article_id'] = _articleId;
    map['link'] = _link;
    map['title'] = _title;
    map['description'] = _description;
    map['content'] = _content;
    map['keywords'] = _keywords;
    map['creator'] = _creator;
    map['language'] = _language;
    map['country'] = _country;
    map['category'] = _category;
    map['datatype'] = _datatype;
    map['pubDate'] = _pubDate;
    map['pubDateTZ'] = _pubDateTZ;
    map['image_url'] = _imageUrl;
    map['video_url'] = _videoUrl;
    map['source_id'] = _sourceId;
    map['source_name'] = _sourceName;
    map['source_priority'] = _sourcePriority;
    map['source_url'] = _sourceUrl;
    map['source_icon'] = _sourceIcon;
    map['sentiment'] = _sentiment;
    map['sentiment_stats'] = _sentimentStats;
    map['ai_tag'] = _aiTag;
    map['ai_region'] = _aiRegion;
    map['ai_org'] = _aiOrg;
    map['ai_summary'] = _aiSummary;
    map['duplicate'] = _duplicate;
    return map;
  }

}