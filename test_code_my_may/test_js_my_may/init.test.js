// init.test.js
// @jest-environment jsdom

const {
  init,
  setMocks,
} = require('./init.js');

// ─── Helpers ─────────────────────────────────────────────────────────────────

// Retourne la date d'aujourd'hui au format YYYY-MM-DD
function getTodayString() {
  const now = new Date();
  const y = now.getFullYear();
  const m = String(now.getMonth() + 1).padStart(2, '0');
  const d = String(now.getDate()).padStart(2, '0');
  return `${y}-${m}-${d}`;
}

// Retourne l'heure actuelle au format HH:MM
function getCurrentTimeString() {
  const now = new Date();
  const h = String(now.getHours()).padStart(2, '0');
  const m = String(now.getMinutes()).padStart(2, '0');
  return `${h}:${m}`;
}

// ─── Setup global des mocks ───────────────────────────────────────────────────
let mocks;

beforeEach(() => {
  mocks = {
    buildSearchBlock:    jest.fn(),
    renderSubscriptions: jest.fn(),
    renderLiveData:      jest.fn(),
    renderReservations:  jest.fn(),
    animateBuses:        jest.fn(),
  };
  setMocks(mocks);
  window.scrollTo = jest.fn();
});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 1 – Calcul de la date et de l'heure
// ════════════════════════════════════════════════════════════════════════════
describe('init – Calcul de la date et de l\'heure', () => {

  test('la date calculée correspond à aujourd\'hui (YYYY-MM-DD)', () => {
    init();
    const today = getTodayString();
    // buildSearchBlock doit avoir reçu la bonne date
    expect(mocks.buildSearchBlock).toHaveBeenCalledWith('home', today, expect.any(String));
  });

  test('l\'heure calculée est au format HH:MM', () => {
    init();
    const callArgs = mocks.buildSearchBlock.mock.calls[0]; // 1er appel
    const time = callArgs[2]; // 3e argument = currentTime
    expect(time).toMatch(/^\d{2}:\d{2}$/);
  });

  test('le mois est toujours sur 2 chiffres (zéro padding)', () => {
    // Simuler un mois < 10 (ex: janvier = mois 1 → "01")
    const spy = jest.spyOn(global, 'Date').mockImplementation(() => ({
      getFullYear: () => 2025,
      getMonth:    () => 0,   // janvier → mois = 1 → "01"
      getDate:     () => 5,   // jour 5 → "05"
      getHours:    () => 9,
      getMinutes:  () => 7,
    }));

    init();

    expect(mocks.buildSearchBlock).toHaveBeenCalledWith('home', '2025-01-05', '09:07');
    spy.mockRestore();
  });

  test('le jour est toujours sur 2 chiffres (zéro padding)', () => {
    const spy = jest.spyOn(global, 'Date').mockImplementation(() => ({
      getFullYear: () => 2025,
      getMonth:    () => 11,  // décembre → "12"
      getDate:     () => 3,   // jour 3 → "03"
      getHours:    () => 14,
      getMinutes:  () => 30,
    }));

    init();

    expect(mocks.buildSearchBlock).toHaveBeenCalledWith('home', '2025-12-03', '14:30');
    spy.mockRestore();
  });

  test('l\'heure est sur 2 chiffres (zéro padding)', () => {
    const spy = jest.spyOn(global, 'Date').mockImplementation(() => ({
      getFullYear: () => 2025,
      getMonth:    () => 5,
      getDate:     () => 15,
      getHours:    () => 8,   // 8 → "08"
      getMinutes:  () => 4,   // 4 → "04"
    }));

    init();

    expect(mocks.buildSearchBlock).toHaveBeenCalledWith('home', '2025-06-15', '08:04');
    spy.mockRestore();
  });

});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 2 – Appels à buildSearchBlock
// ════════════════════════════════════════════════════════════════════════════
describe('init – buildSearchBlock', () => {

  test('est appelée exactement 2 fois', () => {
    init();
    expect(mocks.buildSearchBlock).toHaveBeenCalledTimes(2);
  });

  test('est appelée avec "home" en premier', () => {
    init();
    expect(mocks.buildSearchBlock.mock.calls[0][0]).toBe('home');
  });

  test('est appelée avec "trajets" en second', () => {
    init();
    expect(mocks.buildSearchBlock.mock.calls[1][0]).toBe('trajets');
  });

  test('les deux appels reçoivent la même date et la même heure', () => {
    init();
    const [call1, call2] = mocks.buildSearchBlock.mock.calls;
    expect(call1[1]).toBe(call2[1]); // même date
    expect(call1[2]).toBe(call2[2]); // même heure
  });

});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 3 – Appels aux fonctions de rendu
// ════════════════════════════════════════════════════════════════════════════
describe('init – Fonctions de rendu', () => {

  test('renderSubscriptions est appelée avec "mensuel"', () => {
    init();
    expect(mocks.renderSubscriptions).toHaveBeenCalledWith('mensuel');
    expect(mocks.renderSubscriptions).toHaveBeenCalledTimes(1);
  });

  test('renderLiveData est appelée une fois', () => {
    init();
    expect(mocks.renderLiveData).toHaveBeenCalledTimes(1);
  });

  test('renderReservations est appelée une fois', () => {
    init();
    expect(mocks.renderReservations).toHaveBeenCalledTimes(1);
  });

  test('animateBuses est appelée une fois', () => {
    init();
    expect(mocks.animateBuses).toHaveBeenCalledTimes(1);
  });

});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 4 – Ordre d'exécution
// ════════════════════════════════════════════════════════════════════════════
describe('init – Ordre d\'exécution', () => {

  test('toutes les fonctions sont appelées dans le bon ordre', () => {
    const order = [];
    mocks.buildSearchBlock    = jest.fn(() => order.push('buildSearchBlock'));
    mocks.renderSubscriptions = jest.fn(() => order.push('renderSubscriptions'));
    mocks.renderLiveData      = jest.fn(() => order.push('renderLiveData'));
    mocks.renderReservations  = jest.fn(() => order.push('renderReservations'));
    mocks.animateBuses        = jest.fn(() => order.push('animateBuses'));
    setMocks(mocks);

    init();

    expect(order).toEqual([
      'buildSearchBlock',    // home
      'buildSearchBlock',    // trajets
      'renderSubscriptions',
      'renderLiveData',
      'renderReservations',
      'animateBuses',
    ]);
  });

});

// ════════════════════════════════════════════════════════════════════════════
// GROUPE 5 – Robustesse
// ════════════════════════════════════════════════════════════════════════════
describe('init – Robustesse', () => {

  test('ne lève pas d\'erreur lors d\'un appel normal', () => {
    expect(() => init()).not.toThrow();
  });

  test('peut être appelée plusieurs fois sans erreur', () => {
    expect(() => {
      init();
      init();
      init();
    }).not.toThrow();
  });

  test('chaque appel à init() recharge toutes les fonctions', () => {
    init();
    init();
    expect(mocks.renderLiveData).toHaveBeenCalledTimes(2);
    expect(mocks.animateBuses).toHaveBeenCalledTimes(2);
  });

});
