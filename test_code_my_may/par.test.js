'use strict';

/**
 * =============================================================
 *  FICHIER DE TESTS JEST — par.js
 *  Fonctions testées : init(), showPage(), buildSearchBlock()
 *  Auteur : Projet TN Transport
 * =============================================================
 *
 *  PRÉREQUIS :
 *    npm install --save-dev jest jest-environment-jsdom
 *
 *  LANCER LES TESTS :
 *    npx jest par.test.js --verbose
 *
 *  CONFIGURATION (package.json) :
 *    "jest": { "testEnvironment": "jsdom" }
 *
 *  POURQUOI jsdom ?
 *    Les 3 fonctions manipulent le DOM (getElementById, classList…).
 *    jsdom simule un navigateur dans Node.js afin que Jest puisse
 *    exécuter ce code sans ouvrir Chrome.
 * =============================================================
 */

// ---------------------------------------------------------------
//  MISE EN PLACE DU DOM MINIMAL (simulé avant chaque test)
// ---------------------------------------------------------------

/**
 * beforeEach : s'exécute AVANT chaque describe/test.
 * On reconstruit un DOM propre pour éviter que les effets
 * d'un test ne polluent le suivant.
 */
beforeEach(() => {
  document.body.innerHTML = `
    <!-- Pages nécessaires pour showPage() -->
    <div id="page-home"   class="page active"></div>
    <div id="page-trajets" class="page"></div>
    <div id="page-abonnements" class="page"></div>
    <div id="page-mesres" class="page"></div>

    <!-- Liens de navigation nécessaires pour showPage() -->
    <nav>
      <ul class="nav-links">
        <li><a id="nav-home"   href="#">Accueil</a></li>
        <li><a id="nav-trajets" href="#">Trajets</a></li>
        <li><a id="nav-abonnements" href="#">Abonnements</a></li>
        <li><a id="nav-mesres" href="#">Mes réservations</a></li>
      </ul>
    </nav>

    <!-- Conteneurs nécessaires pour buildSearchBlock() -->
    <div id="search-block-home"></div>
    <div id="search-block-trajets"></div>
  `;
});

// ---------------------------------------------------------------
//  CHARGEMENT DU MODULE
// ---------------------------------------------------------------

/**
 * On charge par.js avec require() en mode CommonJS.
 * Comme par.js est écrit en 'use strict' sans export,
 * on extrait les fonctions depuis le contexte global (global.*).
 *
 * ALTERNATIVE : si par.js utilise module.exports, remplacer par :
 *   const { init, showPage, buildSearchBlock } = require('./par');
 */

// Simulation des fonctions globales appelées par init()
// qui ne font pas partie des 3 fonctions testées.
global.renderSubscriptions = jest.fn();
global.renderLiveData      = jest.fn();
global.renderReservations  = jest.fn();
global.animateBuses        = jest.fn();

// Injection du fichier dans le contexte global Node/jsdom
const fs   = require('fs');
const path = require('path');
const code = fs.readFileSync(path.resolve(__dirname, 'par.js'), 'utf8');

// On évalue le code dans le contexte global pour accéder aux fonctions
// (elles sont déclarées avec function => elles tombent dans global)
eval(code); // eslint-disable-line no-eval

// Récupération des fonctions globales exposées par par.js
const { init, showPage, buildSearchBlock } = global;

// ===============================================================
//  GROUPE 1 — Tests de buildSearchBlock()
// ===============================================================

/**
 * buildSearchBlock(blockId, date, time)
 *
 * RÔLE : Génère et injecte le formulaire de recherche de trajet
 *        dans l'élément DOM #search-block-<blockId>.
 *
 * PARAMÈTRES :
 *   blockId (string) — identifiant du bloc ('home' ou 'trajets')
 *   date    (string) — date au format YYYY-MM-DD
 *   time    (string) — heure au format HH:MM
 */
describe('buildSearchBlock()', () => {

  // -----------------------------------------------------------
  //  Test 1.1 — Le conteneur est rempli
  // -----------------------------------------------------------
  /**
   * POURQUOI : si rien n'est injecté, tous les tests suivants
   * échoueraient. C'est le test de base ("smoke test").
   */
  test('doit injecter du contenu HTML dans le conteneur', () => {
    buildSearchBlock('home', '2025-05-14', '09:00');

    const container = document.getElementById('search-block-home');

    // Le conteneur ne doit plus être vide
    expect(container.innerHTML).not.toBe('');
    expect(container.innerHTML.length).toBeGreaterThan(50);
  });

  // -----------------------------------------------------------
  //  Test 1.2 — La date est bien insérée dans l'input
  // -----------------------------------------------------------
  /**
   * POURQUOI : si la date n'est pas transmise au champ <input>,
   * l'utilisateur verrait un champ vide à l'ouverture de la page.
   */
  test('doit placer la date fournie dans le champ date', () => {
    const DATE = '2025-06-01';
    buildSearchBlock('home', DATE, '08:30');

    const input = document.getElementById('date-home');

    expect(input).not.toBeNull();           // l'input existe
    expect(input.value).toBe(DATE);         // la valeur est correcte
  });

  // -----------------------------------------------------------
  //  Test 1.3 — L'heure est bien insérée dans l'input
  // -----------------------------------------------------------
  /**
   * POURQUOI : même raison que pour la date — l'heure courante
   * doit pré-remplir le formulaire.
   */
  test('doit placer l\'heure fournie dans le champ heure', () => {
    const TIME = '14:35';
    buildSearchBlock('trajets', '2025-05-14', TIME);

    const input = document.getElementById('time-trajets');

    expect(input).not.toBeNull();
    expect(input.value).toBe(TIME);
  });

  // -----------------------------------------------------------
  //  Test 1.4 — Le select "Départ" contient les stations
  // -----------------------------------------------------------
  /**
   * POURQUOI : les stations viennent de ROUTE_DATA.stations.
   * Si la liste est vide ou mal générée, l'utilisateur ne peut
   * pas choisir de station de départ.
   */
  test('doit remplir le select "Départ" avec les stations', () => {
    buildSearchBlock('home', '2025-05-14', '10:00');

    const select = document.getElementById('origin-home');

    expect(select).not.toBeNull();
    // On attend au moins l'option vide + toutes les stations
    expect(select.options.length).toBeGreaterThan(1);
    // Vérifie qu'une station connue est bien présente
    const values = Array.from(select.options).map(o => o.value);
    expect(values).toContain('Barcelone');
    expect(values).toContain('Tunis Marine');
  });

  // -----------------------------------------------------------
  //  Test 1.5 — Le bloc "nuit" est masqué par défaut
  // -----------------------------------------------------------
  /**
   * POURQUOI : l'avertissement de tarif de nuit ne doit
   * s'afficher que si l'utilisateur saisit une heure de nuit.
   * Par défaut il doit être invisible.
   */
  test('le bloc d\'avertissement nuit ne doit pas être visible au départ', () => {
    buildSearchBlock('home', '2025-05-14', '10:00');

    const warning = document.getElementById('night-warning-home');

    expect(warning).not.toBeNull();
    // La classe CSS 'visible' ou le style display ne doit pas
    // indiquer une visibilité active (pas de classe 'show'/'visible')
    expect(warning.classList.contains('visible')).toBe(false);
    expect(warning.classList.contains('show')).toBe(false);
  });

  // -----------------------------------------------------------
  //  Test 1.6 — Ne plante pas si l'ID n'existe pas
  // -----------------------------------------------------------
  /**
   * POURQUOI : robustesse — si le DOM est incomplet,
   * la fonction doit échouer silencieusement (return early)
   * plutôt que de lever une TypeError.
   */
  test('ne doit pas lever d\'erreur si le conteneur est absent', () => {
    expect(() => {
      buildSearchBlock('inexistant', '2025-05-14', '10:00');
    }).not.toThrow();
  });

});

// ===============================================================
//  GROUPE 2 — Tests de showPage()
// ===============================================================

/**
 * showPage(pageId)
 *
 * RÔLE : Affiche la page demandée et masque les autres.
 *        Met à jour la navigation (lien actif).
 *        Fait défiler la fenêtre en haut.
 *        Appelle renderReservations() si pageId === 'mesres'.
 *
 * PARAMÈTRE :
 *   pageId (string) — identifiant de la page ('home', 'trajets', …)
 */
describe('showPage()', () => {

  // -----------------------------------------------------------
  //  Test 2.1 — La page cible reçoit la classe 'active'
  // -----------------------------------------------------------
  /**
   * POURQUOI : sans la classe 'active', la page reste invisible
   * (display:none en CSS). C'est le comportement fondamental.
   */
  test('doit ajouter la classe active à la page cible', () => {
    showPage('trajets');

    const page = document.getElementById('page-trajets');
    expect(page.classList.contains('active')).toBe(true);
  });

  // -----------------------------------------------------------
  //  Test 2.2 — Les autres pages perdent la classe 'active'
  // -----------------------------------------------------------
  /**
   * POURQUOI : si les autres pages gardent 'active', plusieurs
   * pages seraient visibles simultanément — comportement incorrect.
   */
  test('doit retirer la classe active des autres pages', () => {
    // On part de la situation initiale : home est active
    showPage('trajets');

    const pageHome = document.getElementById('page-home');
    const pageAbo  = document.getElementById('page-abonnements');

    expect(pageHome.classList.contains('active')).toBe(false);
    expect(pageAbo.classList.contains('active')).toBe(false);
  });

  // -----------------------------------------------------------
  //  Test 2.3 — Une seule page est active à la fois
  // -----------------------------------------------------------
  /**
   * POURQUOI : test d'intégrité — confirme qu'il n'y a jamais
   * deux pages actives en même temps.
   */
  test('doit avoir exactement une seule page active', () => {
    showPage('abonnements');

    const actives = document.querySelectorAll('.page.active');
    expect(actives.length).toBe(1);
    expect(actives[0].id).toBe('page-abonnements');
  });

  // -----------------------------------------------------------
  //  Test 2.4 — Le lien de navigation est marqué actif
  // -----------------------------------------------------------
  /**
   * POURQUOI : la navigation visuelle (lien surligné) doit
   * correspondre à la page affichée.
   */
  test('doit ajouter la classe active au lien de navigation correspondant', () => {
    showPage('trajets');

    const navLink = document.getElementById('nav-trajets');
    expect(navLink.classList.contains('active')).toBe(true);
  });

  // -----------------------------------------------------------
  //  Test 2.5 — Les autres liens nav perdent la classe 'active'
  // -----------------------------------------------------------
  /**
   * POURQUOI : un seul lien de nav doit être en surbrillance.
   */
  test('doit retirer la classe active des autres liens nav', () => {
    showPage('trajets');

    const navHome = document.getElementById('nav-home');
    expect(navHome.classList.contains('active')).toBe(false);
  });

  // -----------------------------------------------------------
  //  Test 2.6 — renderReservations() appelé pour 'mesres'
  // -----------------------------------------------------------
  /**
   * POURQUOI : la page "Mes réservations" recharge les données
   * à chaque visite. Si ce rappel est absent, la liste serait
   * périmée.
   */
  test('doit appeler renderReservations() quand pageId === mesres', () => {
    // On réinitialise le compteur d'appels du mock
    global.renderReservations.mockClear();

    showPage('mesres');

    expect(global.renderReservations).toHaveBeenCalledTimes(1);
  });

  // -----------------------------------------------------------
  //  Test 2.7 — renderReservations() NON appelé pour 'home'
  // -----------------------------------------------------------
  /**
   * POURQUOI : vérification inverse — on ne recharge pas
   * inutilement les réservations sur d'autres pages.
   */
  test('ne doit PAS appeler renderReservations() pour les autres pages', () => {
    global.renderReservations.mockClear();

    showPage('home');

    expect(global.renderReservations).not.toHaveBeenCalled();
  });

});

// ===============================================================
//  GROUPE 3 — Tests de init()
// ===============================================================

/**
 * init()
 *
 * RÔLE : Point d'entrée de l'application.
 *        Calcule la date et l'heure actuelles.
 *        Construit les deux blocs de recherche.
 *        Appelle renderSubscriptions(), renderLiveData(),
 *        renderReservations(), animateBuses().
 *
 * PARAMÈTRES : aucun (lit new Date() en interne)
 */
describe('init()', () => {

  // -----------------------------------------------------------
  //  Test 3.1 — Les deux blocs de recherche sont construits
  // -----------------------------------------------------------
  /**
   * POURQUOI : init() doit appeler buildSearchBlock() pour
   * 'home' ET pour 'trajets'. Si l'un manque, la page
   * correspondante sera vide.
   */
  test('doit construire les deux blocs de recherche', () => {
    init();

    const blockHome   = document.getElementById('search-block-home');
    const blockTrajets = document.getElementById('search-block-trajets');

    expect(blockHome.innerHTML).not.toBe('');
    expect(blockTrajets.innerHTML).not.toBe('');
  });

  // -----------------------------------------------------------
  //  Test 3.2 — La date du jour est pré-remplie
  // -----------------------------------------------------------
  /**
   * POURQUOI : l'utilisateur doit voir la date d'aujourd'hui
   * sans avoir à la saisir manuellement.
   *
   * On calcule la date attendue de la même manière que init()
   * pour que le test reste valide n'importe quel jour.
   */
  test('doit pré-remplir les champs date avec la date du jour', () => {
    init();

    // Calcul de la date attendue (même logique que init())
    const now   = new Date();
    let annee   = now.getFullYear();
    let mois    = now.getMonth() + 1;
    let jour    = now.getDate();
    if (mois < 10) mois = '0' + mois;
    if (jour < 10) jour = '0' + jour;
    const today = annee + '-' + mois + '-' + jour;

    const inputHome = document.getElementById('date-home');
    expect(inputHome.value).toBe(today);
  });

  // -----------------------------------------------------------
  //  Test 3.3 — renderSubscriptions() est appelé avec 'mensuel'
  // -----------------------------------------------------------
  /**
   * POURQUOI : la page Abonnements doit afficher par défaut
   * les abonnements mensuels. Si l'argument est incorrect,
   * un mauvais onglet serait sélectionné.
   */
  test('doit appeler renderSubscriptions avec "mensuel"', () => {
    global.renderSubscriptions.mockClear();

    init();

    expect(global.renderSubscriptions).toHaveBeenCalledWith('mensuel');
  });

  // -----------------------------------------------------------
  //  Test 3.4 — renderLiveData() est appelé
  // -----------------------------------------------------------
  /**
   * POURQUOI : le tableau des perturbations en temps réel
   * doit être chargé au démarrage.
   */
  test('doit appeler renderLiveData()', () => {
    global.renderLiveData.mockClear();

    init();

    expect(global.renderLiveData).toHaveBeenCalledTimes(1);
  });

  // -----------------------------------------------------------
  //  Test 3.5 — animateBuses() est appelé
  // -----------------------------------------------------------
  /**
   * POURQUOI : l'animation des bus sur la carte d'accueil
   * doit démarrer lors de l'initialisation.
   */
  test('doit appeler animateBuses()', () => {
    global.animateBuses.mockClear();

    init();

    expect(global.animateBuses).toHaveBeenCalledTimes(1);
  });

  // -----------------------------------------------------------
  //  Test 3.6 — init() ne doit pas lever d'erreur
  // -----------------------------------------------------------
  /**
   * POURQUOI : un crash à l'initialisation bloquerait toute
   * l'application. Ce test garantit l'absence d'exception.
   */
  test('ne doit pas lever d\'erreur lors de l\'exécution', () => {
    expect(() => init()).not.toThrow();
  });

});

/**
 * =============================================================
 *  RÉSUMÉ DES TESTS
 * =============================================================
 *
 *  buildSearchBlock() — 6 tests
 *  ┌─────────────────────────────────────────────────────────┐
 *  │ 1.1  Contenu HTML injecté dans le conteneur            │
 *  │ 1.2  Champ date pré-rempli avec la valeur fournie      │
 *  │ 1.3  Champ heure pré-rempli avec la valeur fournie     │
 *  │ 1.4  Select "Départ" contient les stations ROUTE_DATA  │
 *  │ 1.5  Bloc avertissement nuit masqué par défaut         │
 *  │ 1.6  Aucun crash si le conteneur DOM n'existe pas      │
 *  └─────────────────────────────────────────────────────────┘
 *
 *  showPage() — 7 tests
 *  ┌─────────────────────────────────────────────────────────┐
 *  │ 2.1  Page cible reçoit la classe "active"              │
 *  │ 2.2  Autres pages perdent la classe "active"           │
 *  │ 2.3  Exactement une seule page active à la fois        │
 *  │ 2.4  Lien nav correspondant reçoit la classe "active"  │
 *  │ 2.5  Autres liens nav perdent la classe "active"       │
 *  │ 2.6  renderReservations() appelé pour "mesres"         │
 *  │ 2.7  renderReservations() NON appelé pour "home"       │
 *  └─────────────────────────────────────────────────────────┘
 *
 *  init() — 6 tests
 *  ┌─────────────────────────────────────────────────────────┐
 *  │ 3.1  Les deux blocs de recherche sont construits        │
 *  │ 3.2  Champs date pré-remplis avec la date du jour       │
 *  │ 3.3  renderSubscriptions() appelé avec "mensuel"        │
 *  │ 3.4  renderLiveData() appelé                           │
 *  │ 3.5  animateBuses() appelé                             │
 *  │ 3.6  Aucune erreur levée                               │
 *  └─────────────────────────────────────────────────────────┘
 *
 *  TOTAL : 19 tests
 * =============================================================
 */
