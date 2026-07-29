/*
 * FLauncher
 * Copyright (C) 2021  Étienne Fesser
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

const romanshFrameworkLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[
  _RomanshMaterialLocalizationsDelegate(),
  _RomanshCupertinoLocalizationsDelegate(),
  _RomanshWidgetsLocalizationsDelegate(),
];

bool _isRomansh(Locale locale) => locale.languageCode == 'rm';

class _RomanshMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _RomanshMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isRomansh(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      GlobalMaterialLocalizations.delegate.load(const Locale('en'));

  @override
  bool shouldReload(_RomanshMaterialLocalizationsDelegate old) => false;
}

class _RomanshCupertinoLocalizationsDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const _RomanshCupertinoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isRomansh(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      GlobalCupertinoLocalizations.delegate.load(const Locale('en'));

  @override
  bool shouldReload(_RomanshCupertinoLocalizationsDelegate old) => false;
}

class _RomanshWidgetsLocalizationsDelegate
    extends LocalizationsDelegate<WidgetsLocalizations> {
  const _RomanshWidgetsLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isRomansh(locale);

  @override
  Future<WidgetsLocalizations> load(Locale locale) =>
      GlobalWidgetsLocalizations.delegate.load(const Locale('en'));

  @override
  bool shouldReload(_RomanshWidgetsLocalizationsDelegate old) => false;
}
