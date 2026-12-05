# Projektziele

## Zweck

Eine kleine Einzelseitenanwendung (SPA) mit Angular und TypeScript erstellen,
mit der Benutzer Markdown-Dateien vollständig im Browser bearbeiten können.
Das Projekt soll außerdem dabei helfen, GitHub Copilot und dessen lokale
Entwicklungsumgebung praktisch kennenzulernen.

## Geplanter erster Funktionsumfang

- Eine oder mehrere Markdown-Dateien vom eigenen Gerät laden.
- Eine ausgewählte Markdown-Datei in einem Editor bearbeiten.
- Eine Vorschau der ausgewählten Datei anzeigen.
- Eine einzelne Markdown-Datei als HTML-Datei exportieren.
- Mehrere ausgewählte Markdown-Dateien umwandeln und die HTML-Dateien
  gemeinsam in einem ZIP-Archiv herunterladen.
- Die Anwendung testen, einschließlich Ende-zu-Ende-Tests mit Playwright.
- Die statische Anwendung auf GitHub Pages veröffentlichen.

## Rahmenbedingungen

- Markdown-Dateien werden im Browser gelesen, bearbeitet, umgewandelt und
  heruntergeladen.
- Die Anwendung hat kein Backend und lädt die Dateien des Benutzers nicht
  hoch.
- Die erste Umsetzung bleibt klein und zum Lernen geeignet.
- Die projektspezifischen Angular-Architekturregeln in den
  [Architekturanweisungen](../.github/instructions/angular-architecture.instructions.md)
  sind einzuhalten.
- Die Copilot-Entwicklungsumgebung und ihre Konfiguration sollen für den
  Projektinhaber verständlich und bearbeitbar sein.
- Die Projektsprache ist Deutsch. Das gilt für Dokumentation, Anweisungen,
  Oberflächentexte, Meldungen, Kommentare und Testbeschreibungen. Verbindliche
  technische Namen und Bezeichner von Angular, TypeScript und anderen
  Werkzeugen bleiben unverändert.

## Nicht Teil der ersten Version

- Ein Backend, Benutzerkonten oder Cloud-Speicher für Markdown-Dateien.
- Gemeinsame Bearbeitung oder eine von der Anwendung verwaltete dauerhafte
  Dateispeicherung.
- Funktionen außerhalb des Ablaufs zum Bearbeiten, Anzeigen und Exportieren
  von Markdown-Dateien.

GitHub Pages stellt die statische Anwendung online bereit. Dafür muss die
Anwendung keine Markdown-Inhalte an einen Server senden. GitHub Copilot kann
bei seiner Verwendung weiterhin GitHub-gehostete Dienste nutzen.
