'use strict';

// ============================================================
//  DONNÉES STATIQUES
// ============================================================
const ROUTE_DATA = {
  "hiver":[
    {"dep":"Barcelone","arr":"Ben Arous","ligne":"Bus 22","first":"05:00","last":"22:00","freq":20},
    {"dep":"Barcelone","arr":"Mégrine Coteau","ligne":"Bus 19","first":"05:00","last":"22:00","freq":20},
    {"dep":"Barcelone","arr":"Mornag","ligne":"Bus 26","first":"05:00","last":"22:00","freq":20},
    {"dep":"Barcelone","arr":"Jardin Thameur","ligne":"Métro 1","first":"05:00","last":"22:30","freq":12},
    {"dep":"Barcelone","arr":"Ariana","ligne":"Métro 2","first":"05:00","last":"22:30","freq":10},
    {"dep":"Barcelone","arr":"Intilaka","ligne":"Métro 5","first":"05:00","last":"22:00","freq":10},
    {"dep":"Tunis Marine","arr":"La Marsa","ligne":"TGM","first":"04:00","last":"22:53","freq":20},
    {"dep":"Tunis Marine","arr":"Sidi Bou Said","ligne":"TGM","first":"04:00","last":"22:53","freq":20},
    {"dep":"Tunis Marine","arr":"Ben Arous","ligne":"Bus 1","first":"05:30","last":"22:00","freq":15},
    {"dep":"Tunis Marine","arr":"Ariana","ligne":"Bus 2","first":"05:30","last":"22:00","freq":15},
    {"dep":"Tunis Marine","arr":"El Mourouj 4","ligne":"Métro 6","first":"05:00","last":"22:00","freq":12},
    {"dep":"Ariana","arr":"Kalâat El Andalous","ligne":"Bus 44","first":"05:30","last":"22:20","freq":30},
    {"dep":"Bab Alioua","arr":"Charguia","ligne":"Bus 50","first":"05:30","last":"21:00","freq":30},
    {"dep":"Carthage","arr":"La Marsa","ligne":"TGM","first":"04:00","last":"22:53","freq":20}
  ],
  "ete":[
    {"dep":"Barcelone","arr":"Ben Arous","ligne":"Bus 22","first":"05:00","last":"23:00","freq":20},
    {"dep":"Barcelone","arr":"Mégrine Coteau","ligne":"Bus 19","first":"05:00","last":"23:00","freq":20},
    {"dep":"Barcelone","arr":"Mornag","ligne":"Bus 26","first":"05:30","last":"22:00","freq":20},
    {"dep":"Barcelone","arr":"Ariana","ligne":"Métro 2","first":"03:54","last":"23:36","freq":10},
    {"dep":"Barcelone","arr":"Intilaka","ligne":"Métro 5","first":"03:43","last":"23:36","freq":12},
    {"dep":"Tunis Marine","arr":"La Marsa","ligne":"TGM","first":"04:00","last":"23:50","freq":20},
    {"dep":"Tunis Marine","arr":"La Goulette Casino","ligne":"TGM","first":"04:00","last":"23:50","freq":20}
  ],
  "ramadan":[
    {"dep":"Barcelone","arr":"Ben Arous","ligne":"Métro 1","first":"03:52","last":"22:30","freq":12},
    {"dep":"Tunis Marine","arr":"La Marsa Plage","ligne":"TGM","first":"04:15","last":"23:00","freq":45},
    {"dep":"Barcelone","arr":"Mégrine Coteau","ligne":"Bus 19","first":"06:20","last":"19:10","freq":30}
  ],
  "stations":["10 Décembre","Ariana","Bab Alioua","Bab El Khadra","Bab Saadoun","Barcelone","Ben Arous","Bouchoucha","Campus","Carthage","Carthage Byrsa","Carthage Présidence","Charguia","Den Den","El Mourouj 1","El Mourouj 2","El Mourouj 3","El Mourouj 4","Habib Thameur","Indépendance","Intilaka","Jardin Thameur","Kalâat El Andalous","Khaireddine","La Goulette","La Marsa","La Marsa Plage","Le Bardo","Le Kram","Manouba","Mannouba Université","Mégrine Coteau","Mégrine Chaker","Mohamed V","Montazah","Mornag","Mourouj","Nelson Mandela","Palais de Justice","Passage","Sidi Bou Said","Slimene Kahia","Tbourba","Tunis Marine"]
};

const SUBSCRIPTION_DATA = {
  mensuel: [
    { name:'Bus Mensuel', price:20.5, period:'mois', badgeType:'s', badgeLabel:'Standard', features:['Bus illimité','Toutes zones','QR Code inclus'], featured:false },
    { name:'Bus + Métro', price:32, period:'mois', badgeType:'p', badgeLabel:'Populaire',features:['Bus + Métro Léger','Toutes lignes','QR Code inclus'], featured:true  },
    { name:'TGM Mensuel', price:32, period:'mois', badgeType:'b', badgeLabel:'TGM', features:['TGM Tunis–La Marsa','Toutes stations','QR Code inclus'],featured:false },
    { name:'Tout Réseau', price:32, period:'mois', badgeType:'p', badgeLabel:'Complet', features:['Bus + Métro + TGM','Réseau complet','2 QR Codes'], featured:false }
  ],
  semestriel: [
    { name:'Bus Semestriel', price:33.625, period:'semestre', badgeType:'s', badgeLabel:'Standard', features:['6 mois Bus','QR Code inclus'], featured:false },
    { name:'Métro Semestriel', price:24.225, period:'semestre', badgeType:'p', badgeLabel:'Économique',features:['6 mois Métro','QR Code inclus'], featured:true  },
    { name:'TGM Semestriel', price:30.025, period:'semestre', badgeType:'b', badgeLabel:'TGM', features:['6 mois TGM','QR Code inclus'], featured:false }
  ],
  annuel: [
    { name:'Bus Annuel', price:205, period:'an', badgeType:'s', badgeLabel:'Standard', features:['12 mois Bus','QR Code inclus'], featured:false },
    { name:'Bus + Métro', price:320, period:'an', badgeType:'p', badgeLabel:'Premium', features:['Bus + Métro 12 mois','2 QR Codes'], featured:true  },
    { name:'TGM Annuel', price:320, period:'an', badgeType:'b', badgeLabel:'TGM', features:['12 mois TGM','QR Code inclus'], featured:false }
  ],
  etudiant: [
    { name:'Étudiant Bus', price:18, period:'mois', badgeType:'s', badgeLabel:'Étudiant', features:['Bus illimité','Carte étudiant requise'], featured:false },
    { name:'Étudiant Bus+Métro', price:22, period:'mois', badgeType:'p', badgeLabel:'Populaire',features:['Bus + Métro','Carte étudiant'], featured:true  },
    { name:'Scolaire Annuel', price:66.25, period:'an', badgeType:'s', badgeLabel:'Scolaire', features:['Bus annuel','Tarif préférentiel'], featured:false },
    { name:'Univ. Semestriel', price:33.625, period:'semestre', badgeType:'b', badgeLabel:'Univ.', features:['Bus semestriel','Preuve scol. requise'], featured:false }
  ],
  hebdo: [
    { name:'Zone 1', price:5, period:'semaine', badgeType:'s', badgeLabel:'Zone 1', features:['7 jours zone 1','Bus & Métro'], featured:false },
    { name:'Zone 2', price:8, period:'semaine', badgeType:'p', badgeLabel:'Zone 2', features:['7 jours zone 2','Bus & Métro'], featured:true  },
    { name:'Zone 3', price:12, period:'semaine', badgeType:'s', badgeLabel:'Zone 3', features:['7 jours zone 3','Réseau complet'], featured:false },
    { name:'TGM', price:6.5, period:'semaine', badgeType:'b', badgeLabel:'TGM', features:['7 jours TGM','Tunis–La Marsa'], featured:false }
  ]
};

const LIVE_DATA = [
  { name:'Bus 3 – Barcelone', desc:"Barcelone → Ben Arous · 3 min retard", status:'late', color:'y' },
  { name:'Métro 1 – Tunis Marine',desc:"Tunis Marine → Ben Arous · À l'heure", status:'ok', color:'g' },
  { name:'TGM – Tunis Marine', desc:"Tunis Marine → La Marsa Plage · 5 min retard", status:'late', color:'y' },
  { name:'Bus 19 – Barcelone', desc:"Barcelone → Mégrine Coteau · À l'heure", status:'ok', color:'g' },
  { name:'Métro 4 – Tunis Marine',desc:"Tunis Marine → Kheireddine · À l'heure", status:'ok', color:'g' },
  { name:'Bus 22 – Barcelone', desc:"Barcelone → Ben Arous · Hors service", status:'issue', color:'r' },
  { name:'Bus 26 – Barcelone', desc:"Barcelone → Mornag · À l'heure", status:'ok', color:'g' },
  { name:'Métro 6 – Tunis Marine',desc:"Tunis Marine → El Mourouj 4 · 2 min retard", status:'late', color:'y' }
];

// ============================================================
//  STATE
// ============================================================
let currentPeriod  = { home: 'hiver', trajets: 'hiver' };
let selectedPayment = { res: 'Carte', sub: 'Carte' };
let currentTrip    = null;  
let currentSub     = null;  
let selectedSeat   = null;  
let reservationsList = [];  
let occupiedSeats  = {};    

const PLATFORM_FEE = 0.200;

// ============================================================
//  INITIALISATION
// ============================================================
function init() {
  let now = new Date();
  let annee = now.getFullYear();
  let mois = now.getMonth() + 1;
  let jour = now.getDate();
  if (mois < 10) mois = "0" + mois;
  if (jour < 10) jour = "0" + jour;
  let today = annee + "-" + mois + "-" + jour;
 
  let h = now.getHours();
  let m = now.getMinutes();
  if (h < 10) h = "0" + h;
  if (m < 10) m = "0" + m;
  let currentTime = h + ":" + m;

  buildSearchBlock('home', today, currentTime);
  buildSearchBlock('trajets', today, currentTime);
  renderSubscriptions('mensuel');
  renderLiveData();
  renderReservations();
  animateBuses();
}

// ============================================================
//  NAVIGATION
// ============================================================
function showPage(pageId) {
  let pages = document.getElementsByClassName('page');
  for(let i=0; i<pages.length; i++) {
      pages[i].classList.remove('active');
  }
  document.getElementById('page-' + pageId).classList.add('active');
 
  let links = document.querySelectorAll('.nav-links li a');
  for(let i=0; i<links.length; i++) {
      links[i].classList.remove('active');
  }
 
  let navLink = document.getElementById('nav-' + pageId);
  if (navLink) navLink.classList.add('active');
 
  window.scrollTo(0, 0);
  if (pageId === 'mesres') renderReservations();
}

// ============================================================
//  BLOC RECHERCHE
// ============================================================
function buildSearchBlock(blockId, date, time) {
  let container = document.getElementById('search-block-' + blockId);
  if (!container) return;

  let stationOptions = "";
  for(let i=0; i<ROUTE_DATA.stations.length; i++) {
      stationOptions += '<option value="' + ROUTE_DATA.stations[i] + '">' + ROUTE_DATA.stations[i] + '</option>';
  }

  container.innerHTML = `
    <div class="search-card animate-in">
      <div class="search-header">
        <div class="search-title">🔍 Recherche de trajet</div>
        <div class="period-tabs">
          <button class="period-tab active" onclick="setPeriod('${blockId}','hiver',this)">❄️ Hiver</button>
          <button class="period-tab"        onclick="setPeriod('${blockId}','ete',this)">☀️ Été</button>
          <button class="period-tab"        onclick="setPeriod('${blockId}','ramadan',this)">🌙 Ramadan</button>
        </div>
      </div>
      <div class="search-grid">
        <div class="input-group">
          <div class="input-label">Départ</div>
          <div class="input-wrapper"><span class="input-icon">📍</span>
            <select id="origin-${blockId}"><option value="">Choisir une station...</option>${stationOptions}</select>
          </div>
        </div>
        <div class="input-group">
          <div class="input-label">Destination</div>
          <div class="input-wrapper"><span class="input-icon">🏁</span>
            <select id="dest-${blockId}"><option value="">Choisir une station...</option>${stationOptions}</select>
          </div>
        </div>
        <div class="input-group">
          <div class="input-label">Date</div>
          <div class="input-wrapper"><span class="input-icon">📅</span>
            <input type="date" id="date-${blockId}" value="${date}">
          </div>
        </div>
        <div class="input-group">
          <div class="input-label">Heure</div>
          <div class="input-wrapper"><span class="input-icon">⏰</span>
            <input type="time" id="time-${blockId}" value="${time}" onchange="checkNightTime('${blockId}')">
          </div>
        </div>
        <button class="btn-search" onclick="doSearch('${blockId}')">Chercher →</button>
      </div>
      <div class="night-warning" id="night-warning-${blockId}">🌙 Trajet de nuit — tarif +30%</div>
      <div class="tarif-box">
        <div class="tarif-box-title">💰 Tarifs par zone (ticket)</div>
        <div class="tarif-grid">
          <div class="tarif-item"><div class="tarif-zone">Frais plateforme</div><div class="tarif-price" style="color:var(--blue)">0.600</div><div class="tarif-note" style="color:var(--blue)">Toujours fixe · DT</div></div>
          <div class="tarif-item"><div class="tarif-zone">Bus (normal)</div><div class="tarif-price">1.600</div><div class="tarif-note">Nuit: 2.080 DT</div></div>
          <div class="tarif-item"><div class="tarif-zone">Bus (☀️ Été)</div><div class="tarif-price" style="color:#1d4ed8">1.800</div><div class="tarif-note" style="color:#1d4ed8">+20% · Nuit: 2.340</div></div>
          <div class="tarif-item"><div class="tarif-zone">TGM (normal)</div><div class="tarif-price">2.400</div><div class="tarif-note">Nuit: 3.120 DT</div></div>
        </div>
      </div>
      <div class="results-area" id="results-${blockId}"></div>
    </div>
  `;
}
