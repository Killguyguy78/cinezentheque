# Ciné-Zenthèque

Appli personnelle de suivi de films : tier list des films vus, liste à voir priorisée, genres en couleurs, affiches et fiches via TMDB, synchro entre appareils via Supabase.

- Appli web installable (PWA), hébergée sur GitHub Pages.
- `config.js` : URL et clé publique Supabase, clé TMDB (facultative, peut aussi se saisir dans Réglages).
- `schema.sql` : table et règles d'accès à créer une fois dans Supabase.
- `supabase.js` : @supabase/supabase-js 2.119.2 (build UMD).

Données des films : <a href="https://www.themoviedb.org">TMDB</a>. Ce produit utilise l'API TMDB mais n'est ni approuvé ni certifié par TMDB.
