

<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Gestion du catalogue</title>
  <script src="https://cdn.tailwindcss.com/3.4.17"></script>
  <link href="https://fonts.googleapis.com/css2?family=Archivo:wght@400;600;800&display=swap" rel="stylesheet">
  <style type="text/tailwindcss">
    body { font-family: Archivo, sans-serif; }
    .champ { @apply w-full rounded border border-slate-300 bg-white px-3 py-2 focus:outline-none focus:ring-2 focus:ring-teal-600; }
    .btn { @apply rounded bg-teal-800 px-4 py-2 font-semibold text-white hover:bg-teal-900; }
    .cellule { @apply px-4 py-3; }
    .lien { @apply font-semibold text-teal-800 underline; }
    .suppr { @apply ml-3 font-semibold text-red-700 underline disabled:cursor-not-allowed disabled:text-slate-400; }
  </style>
</head>
<body class="bg-slate-100 text-slate-900">

  <header class="bg-teal-900 text-white">
    <div class="mx-auto flex max-w-6xl flex-wrap items-center justify-between gap-3 px-4 py-6">
      <h1 class="text-3xl font-extrabold">Gestion du catalogue</h1>
      <nav class="flex gap-5 font-semibold">
        <a href="#articles" class="hover:underline">Articles</a>
        <a href="#categories" class="hover:underline">Catégories</a>
      </nav>
    </div>
  </header>

  <main class="mx-auto max-w-6xl space-y-10 px-4 py-8">

    <section id="articles" class="space-y-4">
      <h2 class="text-2xl font-extrabold">Articles</h2>

      <form class="grid gap-3 sm:grid-cols-[1fr_14rem_auto]" action="art.php" method="post">
        <input class="champ" type="text" name="mot_cle" placeholder="Rechercher par nom" aria-label="Rechercher par nom">
       

        <select class="champ" name="categorie_id" aria-label="Catégorie">
          <option value="">Toutes les catégories</option>
          <option value="1">Informatique</option>
          <option value="2">Bureautique</option>
        </select>
        <button class="btn" type="submit">Filtrer</button>
      </form>

      <details class="rounded-lg bg-white p-4">
        <summary class="cursor-pointer font-semibold text-teal-800">Ajouter un article</summary>
        <form class="mt-4 grid gap-4 sm:grid-cols-2">
          <label>Référence<input class="champ" name="reference" required></label>
          <label>Nom<input class="champ" name="nom" required></label>
          <label>Prix unitaire (DH)<input class="champ" type="number" name="prix" min="0" step="0.01" required></label>
          <label>Quantité en stock<input class="champ" type="number" name="quantite" min="0" required></label>
          <label>Date de création<input class="champ" type="date" name="date_creation" required></label>
          <label>Catégorie
            <select class="champ" name="categorie_id" required>
              <option value="">Choisir</option>
              <option value="1">Informatique</option>
              <option value="2">Bureautique</option>
            </select>
          </label>
          <label class="sm:col-span-2">Description<textarea class="champ" name="description" rows="3"></textarea></label>
          <button class="btn justify-self-start" type="submit">Ajouter l’article</button>
        </form>
      </details>

      <div class="overflow-x-auto rounded-lg bg-white">
        <table class="w-full whitespace-nowrap text-left">
          <thead class="border-b-2 border-teal-900">
            <tr>
              <th class="cellule">Référence</th><th class="cellule">Nom</th><th class="cellule">Description</th>
              <th class="cellule">Catégorie</th><th class="cellule">Prix (DH)</th><th class="cellule">Stock</th>
              <th class="cellule">Créé le</th><th class="cellule">Actions</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-slate-200">

            <tr>
              <td class="cellule">INF-001</td><td class="cellule">Clavier mécanique</td><td class="cellule">Clavier USB</td>
              <td class="cellule">Informatique</td><td class="cellule">350,00</td><td class="cellule">12</td><td class="cellule">10/12/2026</td>
              <td class="cellule"><button class="lien">Modifier</button><button class="suppr">Supprimer</button></td>
            </tr>
          
          </tbody>
        </table>
      </div>
    </section>

    <section id="categories" class="space-y-4">
      <h2 class="text-2xl font-extrabold">Catégories</h2>

      <form class="grid gap-3 sm:grid-cols-[14rem_1fr_auto]">
        <input class="champ" name="nom" placeholder="Nom de la catégorie" aria-label="Nom de la catégorie" required>
        <input class="champ" name="description" placeholder="Description" aria-label="Description">
        <button class="btn" type="submit">Ajouter la catégorie</button>
      </form>

      <div class="overflow-x-auto rounded-lg bg-white">
        <table class="w-full whitespace-nowrap text-left">
          <thead class="border-b-2 border-teal-900">
            <tr>
              <th class="cellule">Nom</th><th class="cellule">Description</th><th class="cellule">Articles</th>
              <th class="cellule">Prix moyen (DH)</th><th class="cellule">Valeur du stock (DH)</th><th class="cellule">Actions</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-slate-200">
            <tr>
              <td class="cellule">Informatique</td><td class="cellule">Matériel informatique</td><td class="cellule">2</td>
              <td class="cellule">235,00</td><td class="cellule">4 200,00</td>
              <td class="cellule"><button class="lien">Modifier</button><button class="suppr" disabled>Supprimer</button></td>
            </tr>
            <tr>
              <td class="cellule">Bureautique</td><td class="cellule">Mobilier et fournitures</td><td class="cellule">1</td>
              <td class="cellule">890,00</td><td class="cellule">3 560,00</td>
              <td class="cellule"><button class="lien">Modifier</button><button class="suppr" disabled>Supprimer</button></td>
            </tr>
            <tr>
              <td class="cellule">Jardin</td><td class="cellule">Outils de jardin</td><td class="cellule">0</td>
              <td class="cellule">—</td><td class="cellule">0,00</td>
              <td class="cellule"><button class="lien">Modifier</button><button class="suppr">Supprimer</button></td>
            </tr>
          </tbody>
        </table>
      </div>
    </section>

  </main>
</body>
</html>





