# dm-toolset

Eine kleine Einzelseitenanwendung (SPA) mit Angular und TypeScript, mit der
Markdown-Dateien im Browser geladen, bearbeitet, in der Vorschau angezeigt
und als HTML exportiert werden können. Mehrere Dateien lassen sich gemeinsam
umwandeln und als ZIP-Archiv herunterladen.

Das Projekt dient auch dazu, GitHub Copilot und dessen lokale
Entwicklungsumgebung praktisch kennenzulernen. Markdown-Dateien sollen lokal
im Browser verarbeitet werden, ohne Backend und ohne Datei-Upload.

## Projektdokumentation

- [Projektziele](docs/project-goals.md)
- [Angular-Architekturregeln](.github/instructions/angular-architecture.instructions.md)
- [Copilot-Anweisungen](.github/copilot-instructions.md)

## Funktionswünsche

Starte in Copilot Chat den Prompt `/feature-request`, um einen Funktionswunsch
aufzunehmen. Copilot zeigt Titel, Beschreibung und Zielrepository zur Prüfung
an und legt das GitHub-Issue erst nach deiner ausdrücklichen Bestätigung an.
Dafür muss in der lokalen Copilot-Sitzung eine authentifizierte
GitHub-Integration mit Berechtigung zum Erstellen von Issues verfügbar sein.

Das Skript [`scripts/create-issue.sh`](scripts/create-issue.sh) legt ein Issue
mit übergebenem Repository, Titel und Text an. Nach der Issue-Erstellung legt
es einen damit verknüpften GitHub-Branch im Format
`FR-NNNN-beschreibungstext` an, ruft ihn lokal ab und erstellt einen lokalen
Tracking-Branch. Dieser wird nicht automatisch ausgecheckt. Der Copilot-Prompt
ruft das Skript erst nach deiner Bestätigung im Chat auf.

Bei der späteren Umsetzung eines Issues wird ausschließlich auf dem
zugehörigen lokalen Feature-Branch gearbeitet. Feature-Commits werden auf
diesen Branch nach GitHub gepusht. Voraussetzung ist eine installierte und
angemeldete GitHub CLI (`gh auth login`).

## Status

Das Projekt wurde noch nicht als Angular-Anwendung eingerichtet. Quellcode,
Abhängigkeitsverwaltung und Testumgebung werden in einem späteren
Initialisierungsschritt ergänzt.

Als statisches Hosting ist GitHub Pages vorgesehen. Dafür müssen die Inhalte
der Markdown-Dateien den Browser nicht verlassen. Die Verwendung von GitHub
Copilot kann weiterhin GitHub-Dienste erfordern.
