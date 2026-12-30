# STOCKER PRO

Logiciel de gestion commerciale (produits, stocks, ventes, dépenses, achats, livraisons, agenda, clients, fournisseurs, rapports), avec **comptes utilisateurs** et **sauvegarde en ligne** (Supabase).
Site statique : aucun build. Application installable, qui fonctionne aussi hors connexion une fois ouverte.

## Comptes utilisateurs
- À la première ouverture, l'utilisateur crée son compte (nom, e-mail, mot de passe) ou se connecte.
- Ses données sont sauvegardées automatiquement dans son compte (table `sauvegardes`, protégée par RLS : chacun ne voit que ses données).
- Après une désinstallation/réinstallation, il se reconnecte avec le même e-mail et retrouve ses données.
- **Paramètres → Mon compte** : sauvegarder maintenant, restaurer, changer le mot de passe, se déconnecter.

## Partager avec vos clients
Envoyez simplement l'adresse Vercel de votre site. Le client :
1. crée son compte (nom, e-mail, mot de passe) et utilise STOCKER PRO **en ligne** tout de suite ;
2. peut télécharger l'**application Android (APK)** avec le bouton prévu (page de connexion, message de bienvenue et Paramètres → Mon compte) ;
3. se connecte dans l'application avec le même compte et retrouve ses données.

Les APK sont dans `downloads/`. Le bouton télécharge `downloads/STOCKER-PRO-Gratuite.apk`. Pour proposer la version avec licence, changez `STOCKER-PRO-Gratuite.apk` en `STOCKER-PRO-Licence.apk` dans `index.html` (constante `APK_URL`). Pour publier une nouvelle version de l'APK, remplacez le fichier dans `downloads/` sur GitHub : Vercel se met à jour tout seul.

## Contenu
- `index.html` : toute l'application
- `vendor/supabase.min.js` : bibliothèque Supabase (copie locale, fonctionne hors connexion)
- `manifest.webmanifest`, `sw.js`, `icon-*.png` : installation et mode hors connexion
- `downloads/` : les applications Android (APK) proposées au téléchargement
- `vercel.json` : réglages Vercel
- `supabase/schema.sql` : tables de la base (déjà créées sur votre projet)

## Mise en ligne
1. **GitHub** : nouveau dépôt, **Add file → Upload files**, glissez tout le contenu (avec `vendor/` et `supabase/`), `index.html` à la racine, puis **Commit changes**.
2. **Vercel** : **Add New → Project**, choisissez le dépôt, **Framework Preset : Other**, puis **Deploy**.
3. **Supabase → Authentication → URL Configuration** : mettez l'adresse Vercel dans **Site URL** et **Redirect URLs** (liens de confirmation d'e-mail et de réinitialisation du mot de passe).
   - Option : **Authentication → Providers → Email → Confirm email** désactivé pour une inscription immédiate (sinon l'utilisateur confirme d'abord son e-mail).

## Sécurité
- La clé `sb_publishable_...` est publique par conception ; la sécurité repose sur les règles RLS.
- Ne mettez jamais la clé `service_role` dans ce dépôt.
