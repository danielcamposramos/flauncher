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

import 'package:flauncher/l10n/romansh_framework_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const romansh = Locale('rm');

  test("Romansh is app-supported but absent from Flutter's framework tables",
      () {
    expect(AppLocalizations.delegate.isSupported(romansh), isTrue);
    expect(GlobalMaterialLocalizations.delegate.isSupported(romansh), isFalse);
    expect(GlobalCupertinoLocalizations.delegate.isSupported(romansh), isFalse);
    expect(GlobalWidgetsLocalizations.delegate.isSupported(romansh), isFalse);
    expect(
      romanshFrameworkLocalizationsDelegates
          .every((delegate) => !delegate.isSupported(const Locale('en'))),
      isTrue,
    );
  });

  testWidgets(
      "Romansh app strings render while framework widgets use English fallback",
      (tester) async {
    tester.platformDispatcher.localeTestValue = romansh;
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);

    late BuildContext homeContext;
    await tester.pumpWidget(MaterialApp(
      locale: romansh,
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...romanshFrameworkLocalizationsDelegates,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(builder: (context) {
        homeContext = context;
        final appLocalizations = AppLocalizations.of(context)!;
        return Scaffold(
          appBar: AppBar(title: Text(appLocalizations.settings)),
          body: Column(
            children: [
              Text(
                MaterialLocalizations.of(context).backButtonTooltip,
                key: const Key('material-fallback'),
              ),
              Text(
                CupertinoLocalizations.of(context).modalBarrierDismissLabel,
                key: const Key('cupertino-fallback'),
              ),
              Text(
                WidgetsLocalizations.of(context).textDirection.name,
                key: const Key('widgets-fallback'),
              ),
              ElevatedButton(
                key: const Key('open-rm-page'),
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (pageContext) => Scaffold(
                    appBar: AppBar(),
                    body: Text(AppLocalizations.of(pageContext)!.applications),
                  ),
                )),
                child: Text(appLocalizations.open),
              ),
            ],
          ),
        );
      }),
    ));
    await tester.pumpAndSettle();

    expect(Localizations.localeOf(homeContext), romansh);
    expect(find.text('Configuraziuns'), findsOneWidget);
    expect(find.byKey(const Key('material-fallback')), findsOneWidget);
    expect(find.text('Back'), findsOneWidget);
    expect(find.byKey(const Key('cupertino-fallback')), findsOneWidget);
    expect(find.text('Dismiss'), findsOneWidget);
    expect(find.byKey(const Key('widgets-fallback')), findsOneWidget);
    expect(find.text('ltr'), findsOneWidget);

    await tester.tap(find.byKey(const Key('open-rm-page')));
    await tester.pumpAndSettle();

    expect(find.text('Applicaziuns'), findsOneWidget);
    expect(find.byTooltip('Back'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Configuraziuns'), findsOneWidget);
  });
}
