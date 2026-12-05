#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Verwendung: %s --repo EIGENTÜMER/REPOSITORY --title TITEL [--confirmed]\n' "$0" >&2
  printf 'Der Issue-Text wird über die Standardeingabe gelesen.\n' >&2
}

repository=""
title=""
confirmed=false

while (($# > 0)); do
  case "$1" in
    --repo)
      if (($# < 2)); then
        usage
        exit 2
      fi
      repository="$2"
      shift 2
      ;;
    --title)
      if (($# < 2)); then
        usage
        exit 2
      fi
      title="$2"
      shift 2
      ;;
    --confirmed)
      confirmed=true
      shift
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      printf 'Unbekannte Option: %s\n' "$1" >&2
      usage
      exit 2
      ;;
  esac
done

if [[ ! "$repository" =~ ^[[:alnum:]._-]+/[[:alnum:]._-]+$ ]]; then
  printf 'Ungültiges Repository. Erwartet wird EIGENTÜMER/REPOSITORY.\n' >&2
  exit 2
fi

if [[ -z "$title" ]]; then
  printf 'Der Issue-Titel darf nicht leer sein.\n' >&2
  exit 2
fi

body="$(cat)"
if [[ -z "$body" ]]; then
  printf 'Der Issue-Text darf nicht leer sein.\n' >&2
  exit 2
fi

for command_name in gh git iconv sed tr; do
  if ! command -v "$command_name" >/dev/null 2>&1; then
    printf 'Benötigtes Programm nicht gefunden: %s\n' "$command_name" >&2
    exit 1
  fi
done

if ! gh auth status --hostname github.com >/dev/null 2>&1; then
  printf 'Keine gültige GitHub-Anmeldung gefunden. Führe zuerst gh auth login aus.\n' >&2
  exit 1
fi

workspace_repository="$(gh repo view --json nameWithOwner --jq .nameWithOwner)"
if [[ "${workspace_repository,,}" != "${repository,,}" ]]; then
  printf 'Das Arbeitsverzeichnis gehört zu %s, nicht zum angegebenen Repository %s.\n' \
    "$workspace_repository" "$repository" >&2
  exit 1
fi

printf 'Repository: %s\nTitel: %s\n\nIssue-Inhalt:\n%s\n\n' "$repository" "$title" "$body"
printf 'Nach dem Issue wird ein verknüpfter Branch FR-NNNN-Beschreibungstext erstellt und lokal bereitgestellt.\n\n'

if [[ "$confirmed" != true ]]; then
  if [[ ! -r /dev/tty ]]; then
    printf 'Keine interaktive Bestätigung möglich. Prüfe den Entwurf und rufe das Skript nach Bestätigung mit --confirmed erneut auf.\n' >&2
    exit 1
  fi

  read -r -p "Soll dieses Issue samt Branch angelegt werden? Gib zur Bestätigung 'ja' ein: " confirmation </dev/tty
  if [[ "$confirmation" != "ja" ]]; then
    printf 'Abgebrochen; es wurden weder Issue noch Branch angelegt.\n'
    exit 0
  fi
fi

issue_url="$(gh issue create --repo "$repository" --title "$title" --body "$body")"
printf 'Issue erstellt: %s\n' "$issue_url"

issue_number="$(printf '%s\n' "$issue_url" | sed -nE 's#^.*/issues/([0-9]+)$#\1#p')"
if [[ ! "$issue_number" =~ ^[0-9]+$ ]]; then
  printf 'Das Issue wurde erstellt, aber seine Nummer konnte nicht aus der URL gelesen werden: %s\n' "$issue_url" >&2
  exit 1
fi

issue_id="$(printf '%04d' "$issue_number")"
branch_slug="$(printf '%s' "$title" | iconv -f UTF-8 -t ASCII//TRANSLIT | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//')"
if [[ -z "$branch_slug" ]]; then
  branch_slug="feature"
fi
branch_name="FR-${issue_id}-${branch_slug}"

if ! gh issue develop "$issue_number" --repo "$repository" --name "$branch_name"; then
  printf 'Das Issue wurde erstellt (%s), aber der verknüpfte Branch %s konnte nicht auf GitHub angelegt werden.\n' \
    "$issue_url" "$branch_name" >&2
  exit 1
fi

if ! git fetch origin "$branch_name:refs/remotes/origin/$branch_name"; then
  printf 'Issue und GitHub-Branch %s wurden erstellt, aber der Branch konnte lokal nicht abgerufen werden.\n' \
    "$branch_name" >&2
  exit 1
fi

if git show-ref --verify --quiet "refs/heads/$branch_name"; then
  printf 'Der Remote-Branch wurde abgerufen. Der lokale Branch %s existiert bereits und wurde nicht verändert.\n' \
    "$branch_name"
else
  git branch --track "$branch_name" "origin/$branch_name"
  printf 'Lokaler Tracking-Branch erstellt: %s (noch nicht ausgecheckt)\n' "$branch_name"
fi

printf 'Issue und Branch sind verknüpft. Beim Beginn der Umsetzung zuerst den lokalen Feature-Branch auschecken.\n'
