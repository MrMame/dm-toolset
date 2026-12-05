# Anweisungen für GitHub Copilot

Lies vor Änderungen am Projekt `docs/project-goals.md`, um den vorgesehenen
Umfang der Anwendung zu berücksichtigen. Beachte bei Angular- und
TypeScript-Code außerdem
`.github/instructions/angular-architecture.instructions.md`.

Nimm neue Funktionswünsche mit `.github/prompts/feature-request.prompt.md` auf.
Lege ein GitHub-Issue erst an, nachdem der Benutzer Titel, Inhalt und
Zielrepository ausdrücklich bestätigt hat.

Für jedes Feature-Issue wird ein damit verknüpfter Branch im Format
`FR-NNNN-beschreibungstext` angelegt und lokal abgerufen. Bevor du mit der
Umsetzung eines Issues beginnst, arbeite ausschließlich auf dem dazugehörigen
lokalen Feature-Branch. Prüfe Branch und Arbeitsverzeichnis zuerst; wechsle
nicht den Branch, solange dadurch ungesicherte Änderungen verloren gehen oder
dem Feature zugeordnet würden. Erstelle Commits für Feature-Änderungen nur auf
diesem Branch und pushe jeden erstellten Commit zum zugehörigen GitHub-Branch.
Melde fehlgeschlagene Pushes ausdrücklich und behaupte nicht, Änderungen seien
mit GitHub abgeglichen, solange der Push nicht erfolgreich war.

Die Projektsprache ist Deutsch. Verfasse Dokumentation, Anweisungen,
Oberflächentexte, Meldungen, Kommentare und Testbeschreibungen auf Deutsch.
Verbindliche technische Namen und Bezeichner von Angular, TypeScript und
anderen Werkzeugen bleiben unverändert.

Halte die Umsetzung klein. Erläutere Zielkonflikte, wenn eine Anforderung
diesen Projektregeln widerspricht. Frage nach, bevor du den vereinbarten
Umfang erweiterst.
