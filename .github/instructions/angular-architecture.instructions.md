---
applyTo: "**/*.ts,**/*.html,**/*.scss"
---

# Angular-Architekturregeln

Diese Regeln bilden den Ausgangspunkt für das Projekt und sind nicht
unveränderlich. Der Projektinhaber kann sie im Laufe der Entwicklung und mit
wachsendem Verständnis von Angular anpassen.

## Struktur und Komponenten

- Verwende eigenständige Angular-Komponenten und -APIs (Standalone). Führe
  NgModules nur ein, wenn es dafür einen klaren Grund gibt.
- Gliedere den Code nach Anwendungsfunktionen. Halte die Einseitenanwendung
  klein und vermeide zusätzliche Schichten oder Abstraktionen, die keinen
  konkreten Bedarf lösen.
- Komponenten sind für Darstellung und Koordination der Benutzeroberfläche
  zuständig. Markdown-Umwandlung und Export gehören in kleine, unabhängig
  testbare Funktionen oder Dienste.
- Bevorzuge Angular-Abhängigkeitsinjektion und Template-Bindings gegenüber
  manuellen DOM-Manipulationen.

## TypeScript und Angular

- Verwende strenge TypeScript-Typisierung. Vermeide `any` und unsichere
  Typumwandlungen.
- Nutze die eingebaute Kontrollfluss-Syntax in Angular-Templates und aktuelle
  Framework-APIs, statt Abhängigkeiten für bereits vorhandene Funktionen
  hinzuzufügen.
- Verwende Signals für den lokalen reaktiven Zustand, wenn sie den
  Datenfluss verständlicher machen.
- Halte Templates lesbar und barrierearm. Interaktive Steuerelemente brauchen
  Beschriftungen und müssen per Tastatur bedienbar sein.

## Markdown und Browser-Grenzen

- Lies und verarbeite Markdown-Dateien im Browser. Sende Dateiinhalte weder
  an ein Backend noch an einen externen Dienst.
- Behandle Markdown und erzeugtes HTML als nicht vertrauenswürdige Eingaben.
  Umgehe keine Bereinigung und stelle sicher, dass sowohl Vorschau als auch
  exportiertes HTML unsichere Inhalte sicher behandeln.
- Kapsle das Lesen von Browser-Dateien, Downloads und die ZIP-Erstellung in
  kleine, testbare Grenzen.

## Tests und Abhängigkeiten

- Ergänze gezielte Tests für neues Verhalten und berücksichtige dabei
  relevante Grenzfälle.
- Trenne unabhängig von der Benutzeroberfläche testbare Logik von der
  Darstellung.
- Verwende Playwright für Ende-zu-Ende-Tests wichtiger Abläufe, etwa
  Dateiauswahl, Bearbeitung, Vorschau und Export.
- Füge Abhängigkeiten nur hinzu, wenn sie einen konkreten Bedarf lösen, und
  erläutere den Grund für ihre Verwendung.
