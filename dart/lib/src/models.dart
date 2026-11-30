/// Response models for the State Boundaries API.

/// API Response wrapper.
class StateboundariesResponse {
  final String status;
  final dynamic error;
  final StateboundariesData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  StateboundariesResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory StateboundariesResponse.fromJson(Map<String, dynamic> json) => StateboundariesResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? StateboundariesData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the State Boundaries API.

class StateboundariesData {
  String? type;
  List<StateboundariesDataFeaturesItem>? features;

  StateboundariesData({
    this.type,
    this.features,
  });

  factory StateboundariesData.fromJson(Map<String, dynamic> json) => StateboundariesData(
      type: json['type'],
      features: (json['features'] as List?)?.map((e) => StateboundariesDataFeaturesItem.fromJson(e)).toList(),
    );
}

class StateboundariesDataFeaturesItem {
  String? type;
  StateboundariesDataFeaturesItemGeometry? geometry;
  StateboundariesDataFeaturesItemProperties? properties;

  StateboundariesDataFeaturesItem({
    this.type,
    this.geometry,
    this.properties,
  });

  factory StateboundariesDataFeaturesItem.fromJson(Map<String, dynamic> json) => StateboundariesDataFeaturesItem(
      type: json['type'],
      geometry: json['geometry'] != null ? StateboundariesDataFeaturesItemGeometry.fromJson(json['geometry']) : null,
      properties: json['properties'] != null ? StateboundariesDataFeaturesItemProperties.fromJson(json['properties']) : null,
    );
}

class StateboundariesDataFeaturesItemGeometry {
  List<List<List<List<num>>>>? coordinates;
  String? type;

  StateboundariesDataFeaturesItemGeometry({
    this.coordinates,
    this.type,
  });

  factory StateboundariesDataFeaturesItemGeometry.fromJson(Map<String, dynamic> json) => StateboundariesDataFeaturesItemGeometry(
      coordinates: json['coordinates'] == null ? null : (json['coordinates'] as List).map((e0) => (e0 as List).map((e1) => (e1 as List).map((e2) => (e2 as List).map((e3) => e3 as num).toList()).toList()).toList()).toList(),
      type: json['type'],
    );
}

class StateboundariesDataFeaturesItemProperties {
  num? gid;
  String? arealand;
  num? division;
  num? intptlat;
  String? name;
  num? objectid;
  String? areawater;
  num? intptlon;
  String? oid;
  String? funcstat;
  num? centlon;
  String? stusab;
  String? state;
  String? statens;
  num? centlat;
  String? basename;
  String? mtfcc;
  num? region;
  String? lsadc;
  String? geoid;
  StateboundariesDataFeaturesItemPropertiesGeoPoint2d? geoPoint_2d;

  StateboundariesDataFeaturesItemProperties({
    this.gid,
    this.arealand,
    this.division,
    this.intptlat,
    this.name,
    this.objectid,
    this.areawater,
    this.intptlon,
    this.oid,
    this.funcstat,
    this.centlon,
    this.stusab,
    this.state,
    this.statens,
    this.centlat,
    this.basename,
    this.mtfcc,
    this.region,
    this.lsadc,
    this.geoid,
    this.geoPoint_2d,
  });

  factory StateboundariesDataFeaturesItemProperties.fromJson(Map<String, dynamic> json) => StateboundariesDataFeaturesItemProperties(
      gid: json['gid'],
      arealand: json['arealand'],
      division: json['division'],
      intptlat: json['intptlat'],
      name: json['name'],
      objectid: json['objectid'],
      areawater: json['areawater'],
      intptlon: json['intptlon'],
      oid: json['oid'],
      funcstat: json['funcstat'],
      centlon: json['centlon'],
      stusab: json['stusab'],
      state: json['state'],
      statens: json['statens'],
      centlat: json['centlat'],
      basename: json['basename'],
      mtfcc: json['mtfcc'],
      region: json['region'],
      lsadc: json['lsadc'],
      geoid: json['geoid'],
      geoPoint_2d: json['geo_point_2d'] != null ? StateboundariesDataFeaturesItemPropertiesGeoPoint2d.fromJson(json['geo_point_2d']) : null,
    );
}

class StateboundariesDataFeaturesItemPropertiesGeoPoint2d {
  num? lon;
  num? lat;

  StateboundariesDataFeaturesItemPropertiesGeoPoint2d({
    this.lon,
    this.lat,
  });

  factory StateboundariesDataFeaturesItemPropertiesGeoPoint2d.fromJson(Map<String, dynamic> json) => StateboundariesDataFeaturesItemPropertiesGeoPoint2d(
      lon: json['lon'],
      lat: json['lat'],
    );
}

class StateboundariesRequest {
  String state;

  StateboundariesRequest({
    required this.state,
  });

  Map<String, dynamic> toJson() => {
      'state': state,
    };
}
