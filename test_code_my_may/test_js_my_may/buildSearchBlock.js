// buildSearchBlock.js

// ─── ROUTE_DATA injectable (remplacé par setRouteData dans les tests) ─────────
let ROUTE_DATA = { stations: [] };

function setRouteData(data) {
  ROUTE_DATA = data;
}

// ─── Fonction principale ──────────────────────────────────────────────────────
function buildSearchBlock(blockId, date, time) {
  let container = document.getElementById('search-block-' + blockId);
  if (!container) return;

  let stationOptions = "";
  for (let i = 0; i < ROUTE_DATA.stations.length; i++) {
    stationOptions +=
      '<option value="' + ROUTE_DATA.stations[i] + '">' +
      ROUTE_DATA.stations[i] +
      '</option>';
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
            <select id="origin-${blockId}">
              <option value="">Choisir une station...</option>${stationOptions}
            </select>
          </div>
        </div>
        <div class="input-group">
          <div class="input-label">Destination</div>
          <div class="input-wrapper"><span class="input-icon">🏁</span>
            <select id="dest-${blockId}">
              <option value="">Choisir une station...</option>${stationOptions}
            </select>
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
            <input type="time" id="time-${blockId}" value="${time}"
              onchange="checkNightTime('${blockId}')">
          </div>
        </div>
        <button class="btn-search" onclick="doSearch('${blockId}')">Chercher →</button>
      </div>
      <div class="night-warning" id="night-warning-${blockId}">
        🌙 Trajet de nuit — tarif +30%
      </div>
      <div class="tarif-box">
        <div class="tarif-box-title">💰 Tarifs par zone (ticket)</div>
        <div class="tarif-grid">
          <div class="tarif-item">
            <div class="tarif-zone">Frais plateforme</div>
            <div class="tarif-price" style="color:var(--blue)">0.600</div>
            <div class="tarif-note" style="color:var(--blue)">Toujours fixe · DT</div>
          </div>
          <div class="tarif-item">
            <div class="tarif-zone">Bus (normal)</div>
            <div class="tarif-price">1.600</div>
            <div class="tarif-note">Nuit: 2.080 DT</div>
          </div>
          <div class="tarif-item">
            <div class="tarif-zone">Bus (☀️ Été)</div>
            <div class="tarif-price" style="color:#1d4ed8">1.800</div>
            <div class="tarif-note" style="color:#1d4ed8">+20% · Nuit: 2.340</div>
          </div>
          <div class="tarif-item">
            <div class="tarif-zone">TGM (normal)</div>
            <div class="tarif-price">2.400</div>
            <div class="tarif-note">Nuit: 3.120 DT</div>
          </div>
        </div>
      </div>
      <div class="results-area" id="results-${blockId}"></div>
    </div>
  `;
}

module.exports = { buildSearchBlock, setRouteData };
