// showPage.test.js
// @jest-environment jsdom

const { showPage, setRenderReservations } = require('./showPage');

// ─── Helper : construire le DOM de test ──────────────────────────────────────
function buildDOM(pageIds = ['home', 'search', 'mesres'], activeNavIds = ['home', 'search', 'mesres']) {
  document.body.innerHTML = '';

  // Pages
  pageIds.forEach(id => {
    const div = document.createElement('div');
    div.className = 'page';
    div.id = 'page-' + id;
    document.body.appendChild(div);
  });

  // Nav links
  const nav = document.createElement('nav');
  const ul = document.createElement('ul');
  ul.className = 'nav-links';

  activeNavIds.forEach(id => {
    const li = document.createElement('li');
    const a = document.createElement('a');
    a.id = 'nav-' + id;
    a.href = '#';
    a.textContent = id;
    li.appendChild(a);
    ul.appendChild(li);
  });

  nav.appendChild(ul);
  document.body.appendChild(nav);

  // scrollTo mock
  window.scrollTo = jest.fn();
}

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 1 – Activation de la page
// ════════════════════════════════════════════════════════════════════════════
describe('showPage – Activation de la page', () => {

  beforeEach(() => buildDOM());

  test('ajoute la classe "active" à la page cible', () => {
    showPage('home');
    expect(document.getElementById('page-home').classList.contains('active')).toBe(true);
  });

  test('retire la classe "active" de toutes les autres pages', () => {
    // d'abord activer search
    document.getElementById('page-search').classList.add('active');

    showPage('home');

    expect(document.getElementById('page-search').classList.contains('active')).toBe(false);
    expect(document.getElementById('page-mesres').classList.contains('active')).toBe(false);
  });

  test('une seule page est active à la fois', () => {
    showPage('search');

    const activePages = document.querySelectorAll('.page.active');
    expect(activePages.length).toBe(1);
    expect(activePages[0].id).toBe('page-search');
  });

  test('fonctionne en changeant de page plusieurs fois', () => {
    showPage('home');
    showPage('search');
    showPage('mesres');

    const activePages = document.querySelectorAll('.page.active');
    expect(activePages.length).toBe(1);
    expect(activePages[0].id).toBe('page-mesres');
  });

});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 2 – Navigation active
// ════════════════════════════════════════════════════════════════════════════
describe('showPage – Lien de navigation actif', () => {

  beforeEach(() => buildDOM());

  test('ajoute "active" au lien nav correspondant', () => {
    showPage('search');
    expect(document.getElementById('nav-search').classList.contains('active')).toBe(true);
  });

  test('retire "active" des autres liens nav', () => {
    document.getElementById('nav-home').classList.add('active');

    showPage('search');

    expect(document.getElementById('nav-home').classList.contains('active')).toBe(false);
    expect(document.getElementById('nav-mesres').classList.contains('active')).toBe(false);
  });

  test('ne plante pas si le lien nav n\'existe pas', () => {
    // Construire DOM sans nav pour 'about'
    const div = document.createElement('div');
    div.className = 'page';
    div.id = 'page-about';
    document.body.appendChild(div);

    expect(() => showPage('about')).not.toThrow();
  });

  test('un seul lien nav est actif à la fois', () => {
    showPage('mesres');

    const activeLinks = document.querySelectorAll('.nav-links li a.active');
    expect(activeLinks.length).toBe(1);
    expect(activeLinks[0].id).toBe('nav-mesres');
  });

});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 3 – Scroll en haut de page
// ════════════════════════════════════════════════════════════════════════════
describe('showPage – Scroll', () => {

  beforeEach(() => buildDOM());

  test('appelle window.scrollTo(0, 0) à chaque changement de page', () => {
    showPage('home');
    expect(window.scrollTo).toHaveBeenCalledWith(0, 0);
  });

  test('scrollTo est appelé même en changeant plusieurs fois', () => {
    showPage('home');
    showPage('search');
    showPage('mesres');
    expect(window.scrollTo).toHaveBeenCalledTimes(3);
  });

});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 4 – Appel de renderReservations
// ════════════════════════════════════════════════════════════════════════════
describe('showPage – renderReservations', () => {

  beforeEach(() => buildDOM());

  test('appelle renderReservations uniquement pour la page "mesres"', () => {
    const mockRender = jest.fn();
    setRenderReservations(mockRender);

    showPage('mesres');

    expect(mockRender).toHaveBeenCalledTimes(1);
  });

  test('n\'appelle PAS renderReservations pour une autre page', () => {
    const mockRender = jest.fn();
    setRenderReservations(mockRender);

    showPage('home');
    showPage('search');

    expect(mockRender).not.toHaveBeenCalled();
  });

  test('renderReservations est appelé après chaque visite de "mesres"', () => {
    const mockRender = jest.fn();
    setRenderReservations(mockRender);

    showPage('mesres');
    showPage('home');
    showPage('mesres');

    expect(mockRender).toHaveBeenCalledTimes(2);
  });

});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 5 – Cas limites
// ════════════════════════════════════════════════════════════════════════════
describe('showPage – Cas limites', () => {

  test('lève une erreur si la page n\'existe pas dans le DOM', () => {
    buildDOM(['home']); // seule page-home existe
    expect(() => showPage('inexistant')).toThrow();
  });

  test('fonctionne sans aucun lien nav dans le DOM', () => {
    // DOM sans nav du tout
    document.body.innerHTML = `<div class="page" id="page-home"></div>`;
    window.scrollTo = jest.fn();

    expect(() => showPage('home')).not.toThrow();
    expect(document.getElementById('page-home').classList.contains('active')).toBe(true);
  });

  test('fonctionne avec une seule page dans le DOM', () => {
    buildDOM(['home'], ['home']);
    showPage('home');

    expect(document.getElementById('page-home').classList.contains('active')).toBe(true);
    expect(window.scrollTo).toHaveBeenCalledWith(0, 0);
  });

});
