import 'dart:convert';

TimeConfig timeConfigFromJson(String str) =>
    TimeConfig.fromJson(json.decode(str));

String timeConfigToJson(TimeConfig data) => json.encode(data.toJson());

class TimeConfig {
  int? trialTimeHour;
  int? trialTimeMinit;
  int? offerTimeHour;
  int? offerTimeMinit;
  int? activityTimeHour;
  int? activityTimeMinit;

  TimeConfig({
    this.trialTimeHour,
    this.trialTimeMinit,
    this.offerTimeHour,
    this.offerTimeMinit,
    this.activityTimeHour,
    this.activityTimeMinit,
  });

  factory TimeConfig.fromJson(Map<String, dynamic> json) => TimeConfig(
        trialTimeHour: json['trialTimeHour'],
        trialTimeMinit: json['trialTimeMinit'],
        offerTimeHour: json['offerTimeHour'],
        offerTimeMinit: json['offerTimeMinit'],
        activityTimeHour: json['ActivityTimeHour'],
        activityTimeMinit: json['ActivityTimeMinit'],
      );

  Map<String, dynamic> toJson() => {
        'trialTimeHour': trialTimeHour,
        'trialTimeMinit': trialTimeMinit,
        'offerTimeHour': offerTimeHour,
        'offerTimeMinit': offerTimeMinit,
        'ActivityTimeHour': activityTimeHour,
        'ActivityTimeMinit': activityTimeMinit,
      };
}
