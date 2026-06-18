// buildSearchBlock.test.js
// @jest-environment jsdom

const { buildSearchBlock, setRouteData } = require('./buildSearchBlock.js');

// ─── Données de test ──────────────────────────────────────────────────────────
const FAKE_STATIONS = ['Tunis', 'Sousse', 'Sfax', 'Bizerte'];

const TODAY = '2025-06-15';
const TIME  = '09:30';

// ─── Helper : créer un conteneur dans le DOM ──────────────────────────────────
function buildContainer(blockId) {
  document.body.innerHTML = '';
  const div = document.createElement('div');
  div.id = 'search-block-' + blockId;
  document.body.appendChild(div);
}

// ─── Setup avant chaque test ──────────────────────────────────────────────────
beforeEach(() => {
  setRouteData({ stations: FAKE_STATIONS });
});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 1 – Conteneur introuvable
// ════════════════════════════════════════════════════════════════════════════
describe('buildSearchBlock – Conteneur introuvable', () => {

  test('ne plante pas si le conteneur n\'existe pas dans le DOM', () => {
    document.body.innerHTML = ''; // aucun conteneur
    expect(() => buildSearchBlock('home', TODAY, TIME)).not.toThrow();
  });

  test('ne modifie rien si le conteneur est absent', () => {
    document.body.innerHTML = '<div id="autre"></div>';
    buildSearchBlock('home', TODAY, TIME);
    // le div "autre" ne doit pas être modifié
    expect(document.getElementById('autre').innerHTML).toBe('');
  });

});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 2 – Structure HTML générée
// ════════════════════════════════════════════════════════════════════════════
describe('buildSearchBlock – Structure HTML', () => {

  beforeEach(() => buildContainer('home'));

  test('injecte du contenu dans le conteneur', () => {
    buildSearchBlock('home', TODAY, TIME);
    const container = document.getElementById('search-block-home');
    expect(container.innerHTML.trim()).not.toBe('');
  });

  test('crée une carte avec la classe "search-card"', () => {
    buildSearchBlock('home', TODAY, TIME);
    expect(document.querySelector('.search-card')).not.toBeNull();
  });

  test('affiche le titre "Recherche de trajet"', () => {
    buildSearchBlock('home', TODAY, TIME);
    const title = document.querySelector('.search-title');
    expect(title).not.toBeNull();
    expect(title.textContent).toContain('Recherche de trajet');
  });

  test('crée la zone de résultats avec le bon id', () => {
    buildSearchBlock('home', TODAY, TIME);
    expect(document.getElementById('results-home')).not.toBeNull();
  });

  test('crée la zone d\'avertissement nuit avec le bon id', () => {
    buildSearchBlock('home', TODAY, TIME);
    expect(document.getElementById('night-warning-home')).not.toBeNull();
  });

});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 3 – Champs date et heure
// ════════════════════════════════════════════════════════════════════════════
describe('buildSearchBlock – Champs date et heure', () => {

  beforeEach(() => buildContainer('home'));

  test('crée un champ date avec le bon id', () => {
    buildSearchBlock('home', TODAY, TIME);
    expect(document.getElementById('date-home')).not.toBeNull();
  });

  test('la valeur du champ date est correcte', () => {
    buildSearchBlock('home', TODAY, TIME);
    expect(document.getElementById('date-home').value).toBe(TODAY);
  });

  test('crée un champ heure avec le bon id', () => {
    buildSearchBlock('home', TODAY, TIME);
    expect(document.getElementById('time-home')).not.toBeNull();
  });

  test('la valeur du champ heure est correcte', () => {
    buildSearchBlock('home', TODAY, TIME);
    expect(document.getElementById('time-home').value).toBe(TIME);
  });

  test('fonctionne avec une date différente', () => {
    buildSearchBlock('home', '2026-01-01', '00:00');
    expect(document.getElementById('date-home').value).toBe('2026-01-01');
    expect(document.getElementById('time-home').value).toBe('00:00');
  });

});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 4 – Sélecteurs de stations (origine / destination)
// ════════════════════════════════════════════════════════════════════════════
describe('buildSearchBlock – Stations', () => {

  beforeEach(() => buildContainer('home'));

  test('crée le select origine avec le bon id', () => {
    buildSearchBlock('home', TODAY, TIME);
    expect(document.getElementById('origin-home')).not.toBeNull();
  });

  test('crée le select destination avec le bon id', () => {
    buildSearchBlock('home', TODAY, TIME);
    expect(document.getElementById('dest-home')).not.toBeNull();
  });

  test('le select origine contient toutes les stations', () => {
    buildSearchBlock('home', TODAY, TIME);
    const select = document.getElementById('origin-home');
    // +1 pour l'option "Choisir une station..."
    expect(select.options.length).toBe(FAKE_STATIONS.length + 1);
  });

  test('le select destination contient toutes les stations', () => {
    buildSearchBlock('home', TODAY, TIME);
    const select = document.getElementById('dest-home');
    expect(select.options.length).toBe(FAKE_STATIONS.length + 1);
  });

  test('les noms des stations sont corrects dans le select', () => {
    buildSearchBlock('home', TODAY, TIME);
    const select = document.getElementById('origin-home');
    const options = Array.from(select.options).map(o => o.value).filter(v => v !== '');
    expect(options).toEqual(FAKE_STATIONS);
  });

  test('fonctionne avec une liste de stations vide', () => {
    setRouteData({ stations: [] });
    buildContainer('home');
    buildSearchBlock('home', TODAY, TIME);
    const select = document.getElementById('origin-home');
    // seulement l'option par défaut "Choisir une station..."
    expect(select.options.length).toBe(1);
  });

  test('fonctionne avec une seule station', () => {
    setRouteData({ stations: ['Tunis'] });
    buildContainer('home');
    buildSearchBlock('home', TODAY, TIME);
    const select = document.getElementById('origin-home');
    expect(select.options.length).toBe(2);
  });

});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 5 – Onglets de période (hiver / été / ramadan)
// ════════════════════════════════════════════════════════════════════════════
describe('buildSearchBlock – Onglets de période', () => {

  beforeEach(() => buildContainer('home'));

  test('crée 3 onglets de période', () => {
    buildSearchBlock('home', TODAY, TIME);
    const tabs = document.querySelectorAll('.period-tab');
    expect(tabs.length).toBe(3);
  });

  test('l\'onglet Hiver est actif par défaut', () => {
    buildSearchBlock('home', TODAY, TIME);
    const tabs = document.querySelectorAll('.period-tab');
    expect(tabs[0].classList.contains('active')).toBe(true);
  });

  test('les onglets contiennent les bons libellés', () => {
    buildSearchBlock('home', TODAY, TIME);
    const tabs = document.querySelectorAll('.period-tab');
    expect(tabs[0].textContent).toContain('Hiver');
    expect(tabs[1].textContent).toContain('Été');
    expect(tabs[2].textContent).toContain('Ramadan');
  });

});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 6 – Bouton de recherche
// ════════════════════════════════════════════════════════════════════════════
describe('buildSearchBlock – Bouton de recherche', () => {

  beforeEach(() => buildContainer('home'));

  test('crée un bouton de recherche', () => {
    buildSearchBlock('home', TODAY, TIME);
    expect(document.querySelector('.btn-search')).not.toBeNull();
  });

  test('le bouton contient le texte "Chercher"', () => {
    buildSearchBlock('home', TODAY, TIME);
    expect(document.querySelector('.btn-search').textContent).toContain('Chercher');
  });

});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 7 – Blockid différents (home vs trajets)
// ════════════════════════════════════════════════════════════════════════════
describe('buildSearchBlock – Plusieurs blockId', () => {

  test('génère des ids uniques pour "home" et "trajets"', () => {
    // Créer les deux conteneurs
    document.body.innerHTML = `
      <div id="search-block-home"></div>
      <div id="search-block-trajets"></div>
    `;

    buildSearchBlock('home',    TODAY, TIME);
    buildSearchBlock('trajets', TODAY, TIME);

    // Chaque bloc a ses propres ids
    expect(document.getElementById('origin-home')).not.toBeNull();
    expect(document.getElementById('origin-trajets')).not.toBeNull();
    expect(document.getElementById('results-home')).not.toBeNull();
    expect(document.getElementById('results-trajets')).not.toBeNull();
    expect(document.getElementById('date-home')).not.toBeNull();
    expect(document.getElementById('date-trajets')).not.toBeNull();
  });

  test('les deux blocs sont indépendants', () => {
    document.body.innerHTML = `
      <div id="search-block-home"></div>
      <div id="search-block-trajets"></div>
    `;

    buildSearchBlock('home',    '2025-06-15', '09:00');
    buildSearchBlock('trajets', '2025-12-01', '18:00');

    expect(document.getElementById('date-home').value).toBe('2025-06-15');
    expect(document.getElementById('date-trajets').value).toBe('2025-12-01');
  });

});
