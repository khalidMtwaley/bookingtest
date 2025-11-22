import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../theme/theme_enum.dart';


class HiveMethods {
  static final _box = Hive.box('app');

  static String getLang() {
    return _box.get('lang', defaultValue: 'ar');
  }
  // get user id
  static String getUserId() {
    return _box.get('userId', defaultValue: '');
  }
  
  static int getCredits() {
    return _box.get('credits', defaultValue: 0);
  }
  
  static void updateCredits(int credits) {
    _box.put('credits', credits);
  }
  // get business id
  static String getBusinessId() {
    return _box.get('businessId', defaultValue: '');
  }
  static void updateBusinessId(String businessId) {
    _box.put('businessId', businessId);
  }

  
  static void updateUserId(String userId) {
    _box.put('userId', userId);
  }

  static void updateLang(Locale locale) {
    _box.put('lang', locale.languageCode);
  }

  static String? getToken() {
    return _box.get('token');
  }


  static void updateToken(String token) {
    _box.put('token', token);
  }

  static void deleteToken() {
    _box.delete('token');
  }

  static bool isFirstTime() {
    return _box.get('isFirstTime', defaultValue: true);
  }

  static void updateFirstTime() {
    _box.put('isFirstTime', false);
  }

  static ThemeEnum getTheme() {
    return _box.get(
      'theme',
      defaultValue: ThemeEnum.light,
    );
  }

  static void updateThem(ThemeEnum theme) {
    _box.put('theme', theme);
  }
}
