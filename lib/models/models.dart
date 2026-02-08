import 'dart:convert';

import 'large_data.dart';
import 'small_data.dart';

class FlipperConfig {
  final List<String> items;
  final String finalStage;
  final int flipCount;
  final int flipDelay;

  FlipperConfig({required this.items, required this.finalStage, required this.flipCount, required this.flipDelay});

  factory FlipperConfig.fromJson(Map<String, dynamic> json) {
    final items = <String>[];
    if (json['items'] is List) {
      for (var it in json['items']) {
        if (it is Map && it['text'] != null) items.add(it['text'].toString());
      }
    }
    return FlipperConfig(
      items: items,
      finalStage: json['final_stage']?['text'] ?? '',
      flipCount: (json['flip_count'] ?? 0) as int,
      flipDelay: (json['flip_delay'] ?? 0) as int,
    );
  }
}

class BillCard {
  final String id;
  final String title;
  final String subTitle;
  final String paymentAmount;
  final String footerText;
  final String autoPayInfo;
  final FlipperConfig? flipperConfig;
  final String logoUrl;

  BillCard({required this.id, required this.title, required this.subTitle, required this.paymentAmount, required this.footerText, required this.autoPayInfo, this.flipperConfig, required this.logoUrl});

  factory BillCard.fromJson(Map<String, dynamic> json) {
    final props = json['template_properties'] ?? {};
    final body = props['body'] ?? {};
    return BillCard(
      id: json['external_id'] ?? '',
      title: body['title'] ?? '',
      subTitle: body['sub_title'] ?? '',
      paymentAmount: body['payment_amount'] ?? '',
      footerText: body['footer_text'] ?? '',
      autoPayInfo: body['auto_pay_info'] ?? '',
      flipperConfig: body['flipper_config'] != null ? FlipperConfig.fromJson(body['flipper_config']) : null,
      logoUrl: body['logo']?['url'] ?? '',
    );
  }
}

class Section {
  final String title;
  final List<BillCard> children;

  Section({required this.title, required this.children});

  factory Section.fromJson(Map<String, dynamic> json) {
    final tpl = json['template_properties'] ?? {};
    final body = tpl['body'] ?? {};
    final childList = tpl['child_list'] as List? ?? [];
    final children = childList.map((e) => BillCard.fromJson(e as Map<String, dynamic>)).toList();
    return Section(title: body['title'] ?? '', children: children);
  }

  static Section fromSmallData() => Section.fromJson(json.decode(smallData) as Map<String, dynamic>);

  static Section fromLargeData() => Section.fromJson(json.decode(largeDataJson) as Map<String, dynamic>);
}
