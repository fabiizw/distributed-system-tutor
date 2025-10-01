# README

Dieses Projekt enthält Übungen und Lösungen im PDF-Format.

## PDF-Dateien bauen

Um alle PDF-Dateien zu erstellen, führe einfach aus:

```bash
make
```

### Einzelne Datei bauen

Um nur eine bestimmte Datei zu bauen, z.B. `excercises/ntp`, verwende:

```bash
make FILES=excercises/ntp
```

### Mehrere Dateien bauen

Um mehrere Dateien gleichzeitig zu bauen, z.B. `excercises/ntp` und `solutions/ntp_solution`, verwende:

```bash
make FILES="excercises/ntp solutions/ntp_solution"
```
