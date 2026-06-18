// init.js

// ─── Dépendances injectables (remplacées par les mocks dans les tests) ────────
let _buildSearchBlock    = () => {};
let _renderSubscriptions = () => {};
let _renderLiveData      = () => {};
let _renderReservations  = () => {};
let _animateBuses        = () => {};

function setMocks(m) {
  _buildSearchBlock    = m.buildSearchBlock;
  _renderSubscriptions = m.renderSubscriptions;
  _renderLiveData      = m.renderLiveData;
  _renderReservations  = m.renderReservations;
  _animateBuses        = m.animateBuses;
}

// ─── Fonction principale ──────────────────────────────────────────────────────
function init() {
  let now = new Date();
  let annee = now.getFullYear();
  let mois  = now.getMonth() + 1;
  let jour  = now.getDate();
  if (mois < 10) mois = "0" + mois;
  if (jour < 10) jour = "0" + jour;
  let today = annee + "-" + mois + "-" + jour;

  let h = now.getHours();
  let m = now.getMinutes();
  if (h < 10) h = "0" + h;
  if (m < 10) m = "0" + m;
  let currentTime = h + ":" + m;

  _buildSearchBlock('home',    today, currentTime);
  _buildSearchBlock('trajets', today, currentTime);
  _renderSubscriptions('mensuel');
  _renderLiveData();
  _renderReservations();
  _animateBuses();
}

module.exports = { init, setMocks };
