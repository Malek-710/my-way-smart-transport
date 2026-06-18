/**
 * @jest-environment jsdom
 */

const { initCounters, formatCard, showToast } = require('./main');

// ─────────────────────────────────────────────
// formatCard
// ─────────────────────────────────────────────
describe('formatCard()', () => {
  let input;

  beforeEach(() => {
    input = document.createElement('input');
  });

  test('formate 16 chiffres en groupes de 4', () => {
    input.value = '1234567890123456';
    formatCard(input);
    expect(input.value).toBe('1234 5678 9012 3456');
  });

  test('supprime les caractères non numériques', () => {
    input.value = '1234-5678-9012-3456';
    formatCard(input);
    expect(input.value).toBe('1234 5678 9012 3456');
  });

  test('tronque à 16 chiffres maximum', () => {
    input.value = '12345678901234567890'; // 20 chiffres
    formatCard(input);
    expect(input.value).toBe('1234 5678 9012 3456');
  });

  test('gère un numéro partiel (moins de 4 chiffres)', () => {
    input.value = '12';
    formatCard(input);
    expect(input.value).toBe('12');
  });

  test('gère une entrée vide', () => {
    input.value = '';
    formatCard(input);
    expect(input.value).toBe('');
  });

  test('gère exactement 4 chiffres sans espace superflu', () => {
    input.value = '1234';
    formatCard(input);
    expect(input.value).toBe('1234');
  });

  test('gère 8 chiffres → deux groupes', () => {
    input.value = '12345678';
    formatCard(input);
    expect(input.value).toBe('1234 5678');
  });

  test('ignore les espaces et lettres mélangés', () => {
    input.value = 'ab12 cd34 ef56 gh78';
    formatCard(input);
    expect(input.value).toBe('1234 5678');
  });
});

// ─────────────────────────────────────────────
// showToast
// ─────────────────────────────────────────────
describe('showToast()', () => {
  beforeEach(() => {
    document.body.innerHTML = '';
    jest.useFakeTimers();
  });

  afterEach(() => {
    jest.useRealTimers();
  });

  test('crée un élément #toast dans le DOM', () => {
    showToast('Succès !', 'success');
    expect(document.getElementById('toast')).not.toBeNull();
  });

  test('affiche le message passé en paramètre', () => {
    showToast('Paiement accepté', 'success');
    expect(document.getElementById('toast').textContent).toBe('Paiement accepté');
  });

  test('applique les couleurs "success" (fond vert)', () => {
    showToast('OK', 'success');
    const toast = document.getElementById('toast');
    // jsdom convertit les hex en rgb()
    expect(toast.style.background).toBe('rgb(234, 243, 222)'); // #eaf3de
    expect(toast.style.color).toBe('rgb(39, 80, 10)');         // #27500A
  });

  test('applique les couleurs "error" (fond rouge)', () => {
    showToast('Erreur', 'error');
    const toast = document.getElementById('toast');
    expect(toast.style.background).toBe('rgb(252, 235, 235)'); // #fcebeb
    expect(toast.style.color).toBe('rgb(121, 31, 31)');        // #791F1F
  });

  test('supprime un toast précédent avant d\'en créer un nouveau', () => {
    showToast('Premier', 'success');
    showToast('Deuxième', 'success');
    const toasts = document.querySelectorAll('#toast');
    expect(toasts.length).toBe(1);
    expect(toasts[0].textContent).toBe('Deuxième');
  });

  test('retire le toast après 3500 ms', () => {
    showToast('Temporaire', 'success');
    expect(document.getElementById('toast')).not.toBeNull();
    jest.advanceTimersByTime(3500);
    expect(document.getElementById('toast')).toBeNull();
  });

  test('le toast est encore présent avant 3500 ms', () => {
    showToast('Encore là', 'success');
    jest.advanceTimersByTime(3000);
    expect(document.getElementById('toast')).not.toBeNull();
  });
});

// ─────────────────────────────────────────────
// initCounters
// ─────────────────────────────────────────────
describe('initCounters()', () => {
  beforeEach(() => {
    jest.useFakeTimers();
  });

  afterEach(() => {
    jest.useRealTimers();
    document.body.innerHTML = '';
  });

  test('atteint la valeur cible après animation complète', () => {
    document.body.innerHTML = '<span class="counter" data-target="120"></span>';
    initCounters();
    jest.runAllTimers();
    const el = document.querySelector('.counter');
    // fr-FR : 120 → "120"
    expect(el.textContent).toBe('120');
  });

  test('commence à 0 (première frame)', () => {
    document.body.innerHTML = '<span class="counter" data-target="300"></span>';
    initCounters();
    // Avant le premier tick, le texte est encore vide
    expect(document.querySelector('.counter').textContent).toBe('');
  });

  test('gère data-target="0" sans erreur', () => {
    document.body.innerHTML = '<span class="counter" data-target="0"></span>';
    initCounters();
    jest.runAllTimers();
    expect(document.querySelector('.counter').textContent).toBe('0');
  });

  test('gère l\'absence de data-target (défaut = 0)', () => {
    document.body.innerHTML = '<span class="counter"></span>';
    initCounters();
    jest.runAllTimers();
    expect(document.querySelector('.counter').textContent).toBe('0');
  });

  test('anime plusieurs compteurs indépendamment', () => {
    document.body.innerHTML = `
      <span class="counter" data-target="60"></span>
      <span class="counter" data-target="120"></span>
    `;
    initCounters();
    jest.runAllTimers();
    const [c1, c2] = document.querySelectorAll('.counter');
    expect(c1.textContent).toBe('60');
    expect(c2.textContent).toBe('120');
  });
});
