import { defineConfig } from 'vite';

// Bei einer eigenen Subdomain bleibt base '/'. Läuft die App unter einem Pfad
// (neue-app --pfad host/games/<slug>), muss hier '/games/<slug>/' stehen —
// neue-app prüft das vor dem Anlegen.
export default defineConfig({
  base: '/',
});
