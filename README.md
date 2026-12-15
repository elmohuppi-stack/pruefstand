# pruefstand

Eine Zeile: was die App tut und für wen.

**Adresse:** https://pruefstand.elmarhepp.de/ · **Server:** nuernberg-16gb · **Plattform:** [platform](https://github.com/elmohuppi-stack/platform)

## Entwickeln

```sh
npm install
npm run dev
```

## Ausrollen

Ein Push auf `main` rollt aus (GitHub Actions, Workflow `deploy`). Zurückrollen: in GitHub
unter *Actions → deploy → Run workflow* einen älteren Commit angeben. Es gibt keinen anderen Weg
auf den Server; was nicht in `main` steht, wird nicht ausgerollt.

## Konventionen (Prüfung durch `neue-app` und `app-deploy`)

- Der Servicename in `docker-compose.yml` beginnt mit dem Slug (im geteilten Netz global).
- Der Port kommt aus `.env` (`WEB_PORT`), vergeben von `app-new`. Nicht fest eintragen.
- **Kein eigener Postgres.** Datenbanken laufen in `pg-shared`; `app-deploy` bricht sonst ab.
- Geheimnisse nur in `.env` auf dem Server, nie im Repo. Hier steht nur `.env.example`.
- `mem_limit` und Healthcheck bleiben stehen.

## Betrieb

| | |
|---|---|
| Port | siehe `.env` auf dem Server |
| Daten | keine (statisch) |
| Sicherung | nicht nötig |
| Überwachung | UptimeRobot auf die Adresse oben (von Hand einrichten) |
