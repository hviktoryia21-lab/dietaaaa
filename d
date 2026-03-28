<!DOCTYPE html>

<html lang="it">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=no">
<meta name="theme-color" content="#fdf0f5">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-status-bar-style" content="default">
<meta name="apple-mobile-web-app-title" content="La mia dieta">
<title>La mia dieta</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,600;1,400&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
<style>
:root {
  --cream: #fdf0f5;
  --warm: #fad9e8;
  --blush: #f7b8d4;
  --rose: #e8408a;
  --fuchsia: #cc1f77;
  --dark: #8b1a5c;
  --text: #2d0a1e;
  --text-light: #8b4a6a;
  --white: #ffffff;
  --danger: #e53935;
}
* { box-sizing: border-box; margin: 0; padding: 0; -webkit-tap-highlight-color: transparent; }
body { font-family: 'DM Sans', Georgia, sans-serif; background: var(--cream); color: var(--text); min-height: 100vh; }
body::before {
  content: ''; position: fixed; inset: 0;
  background: radial-gradient(ellipse at 10% 20%, rgba(232,64,138,0.10) 0%, transparent 50%),
              radial-gradient(ellipse at 90% 80%, rgba(204,31,119,0.08) 0%, transparent 50%);
  pointer-events: none; z-index: 0;
}
.app { position: relative; z-index: 1; max-width: 430px; margin: 0 auto; padding: 0 0 80px; }

/* HEADER */
.header { padding: 44px 24px 16px; text-align: center; position: relative; }
.header-eyebrow { font-size: 11px; letter-spacing: 3px; text-transform: uppercase; color: var(–rose); margin-bottom: 4px; font-weight: 500; }
.header-title { font-family: ‘Playfair Display’, serif; font-size: 30px; color: var(–text); line-height: 1.2; }
.header-title span { font-style: italic; color: var(–rose); }
.live-time { margin-top: 8px; font-size: 13px; color: var(–text-light); font-weight: 300; }
.edit-toggle {
position: absolute; top: 44px; right: 20px;
background: var(–warm); border: none; border-radius: 14px;
padding: 8px 14px; font-size: 13px; font-weight: 500;
color: var(–dark); cursor: pointer; transition: all 0.2s;
font-family: ‘DM Sans’, sans-serif;
}
.edit-toggle.active { background: var(–fuchsia); color: white; }

/* HERO */
.next-meal-section {
margin: 8px 20px 0;
background: linear-gradient(135deg, #cc1f77 0%, #e8408a 60%, #f06faa 100%);
border-radius: 24px; padding: 26px 24px; color: white; position: relative; overflow: hidden;
}
.next-meal-section::before {
content: ‘’; position: absolute; top: -30px; right: -30px;
width: 120px; height: 120px; border-radius: 50%; background: rgba(255,255,255,0.08);
}
.next-label { font-size: 10px; letter-spacing: 3px; text-transform: uppercase; opacity: 0.85; margin-bottom: 4px; }
.next-meal-name { font-family: ‘Playfair Display’, serif; font-size: 24px; font-weight: 600; margin-bottom: 2px; }
.next-day-name { font-size: 13px; opacity: 0.8; margin-bottom: 16px; }
.next-items { list-style: none; display: flex; flex-direction: column; gap: 7px; }
.next-item { display: flex; align-items: flex-start; gap: 10px; font-size: 14px; line-height: 1.4; }
.next-item-dot { width: 6px; height: 6px; background: rgba(255,255,255,0.7); border-radius: 50%; flex-shrink: 0; margin-top: 5px; }
.next-item-alt { font-size: 11px; opacity: 0.65; display: block; margin-top: 1px; font-style: italic; }

/* TABS */
.tab-row { display: flex; gap: 8px; padding: 18px 20px 4px; }
.tab-btn {
flex-shrink: 0; border: none; background: var(–warm); border-radius: 16px; padding: 8px 18px;
font-family: ‘DM Sans’, sans-serif; font-size: 14px; font-weight: 500;
color: var(–text-light); cursor: pointer; transition: all 0.2s;
}
.tab-btn.active { background: var(–dark); color: white; }

/* DAY NAV */
.day-nav { display: flex; gap: 8px; padding: 4px 20px; overflow-x: auto; scrollbar-width: none; }
.day-nav::-webkit-scrollbar { display: none; }
.day-btn {
flex-shrink: 0; border: none; background: var(–warm); border-radius: 12px; padding: 6px 14px;
font-family: ‘DM Sans’, sans-serif; font-size: 13px; font-weight: 500;
color: var(–text-light); cursor: pointer; transition: all 0.2s;
}
.day-btn.active { background: var(–rose); color: white; }

.section-title { font-family: ‘Playfair Display’, serif; font-size: 20px; padding: 10px 20px 4px; color: var(–text); }
.meals-container { padding: 10px 20px; display: flex; flex-direction: column; gap: 12px; }

/* MEAL CARDS */
.meal-card { background: white; border-radius: 20px; padding: 18px 20px; box-shadow: 0 2px 16px rgba(61,43,31,0.06); }
.meal-card.current-meal { background: linear-gradient(135deg, #fff0f7 0%, #ffe4f2 100%); border: 2px solid var(–blush); }
.meal-card.edit-mode-card { box-shadow: 0 2px 16px rgba(232,64,138,0.12); border: 1.5px solid var(–blush); }
.meal-card-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 12px; }
.meal-icon-name { display: flex; align-items: center; gap: 10px; }
.meal-icon { width: 34px; height: 34px; border-radius: 11px; display: flex; align-items: center; justify-content: center; font-size: 17px; }
.meal-icon.col { background: #fde8f3; }
.meal-icon.spm { background: #fce4f0; }
.meal-icon.pra { background: #fad9eb; }
.meal-icon.spp { background: #fceef6; }
.meal-icon.cen { background: #f7d0e6; }
.meal-name-text { font-family: ‘Playfair Display’, serif; font-size: 17px; font-weight: 600; }
.meal-time-badge { font-size: 11px; color: var(–text-light); background: var(–cream); padding: 3px 10px; border-radius: 20px; font-weight: 500; }
.current-badge { font-size: 10px; background: var(–rose); color: white; padding: 2px 8px; border-radius: 20px; font-weight: 500; }

/* VIEW MODE items */
.meal-items-list { list-style: none; display: flex; flex-direction: column; gap: 6px; }
.meal-item-row { display: flex; align-items: flex-start; gap: 8px; }
.item-name { font-size: 14px; color: var(–text); flex: 1; line-height: 1.4; }
.item-qty { font-size: 12px; color: var(–rose); font-weight: 500; flex-shrink: 0; background: rgba(232,64,138,0.1); padding: 1px 8px; border-radius: 10px; line-height: 1.8; white-space: nowrap; }
.item-alt { font-size: 11px; color: var(–text-light); font-style: italic; margin-top: 1px; }

/* EDIT MODE items */
.edit-items-list { list-style: none; display: flex; flex-direction: column; gap: 8px; }
.edit-item-row { display: flex; align-items: center; gap: 6px; }
.edit-input {
border: 1.5px solid var(–blush); border-radius: 10px; padding: 7px 10px;
font-family: ‘DM Sans’, sans-serif; font-size: 13px; color: var(–text);
background: var(–cream); outline: none; transition: border 0.2s;
}
.edit-input:focus { border-color: var(–rose); background: white; }
.edit-input.name-input { flex: 1; }
.edit-input.qty-input { width: 100px; }
.del-btn {
width: 30px; height: 30px; border: none; background: #ffeaea;
border-radius: 8px; color: var(–danger); font-size: 16px;
cursor: pointer; flex-shrink: 0; display: flex; align-items: center; justify-content: center;
}
.edit-alt-row { padding: 0 36px 0 0; margin-top: -2px; }
.edit-input.alt-input { width: 100%; font-size: 12px; color: var(–text-light); }
.add-item-btn {
margin-top: 10px; width: 100%; border: 1.5px dashed var(–blush);
background: none; border-radius: 12px; padding: 9px;
font-family: ‘DM Sans’, sans-serif; font-size: 13px; font-weight: 500;
color: var(–rose); cursor: pointer; transition: all 0.2s;
}
.add-item-btn:hover { background: var(–warm); }

/* SAVE BAR */
.save-bar {
display: none; position: fixed; bottom: 0; left: 50%; transform: translateX(-50%);
width: 100%; max-width: 430px;
background: rgba(253,240,245,0.96); backdrop-filter: blur(12px);
padding: 12px 20px 28px; border-top: 1px solid var(–blush);
flex-direction: column; gap: 8px; z-index: 100;
}
.save-bar.visible { display: flex; }
.save-btn {
width: 100%; border: none; background: linear-gradient(135deg, var(–fuchsia), var(–rose));
color: white; border-radius: 16px; padding: 14px;
font-family: ‘DM Sans’, sans-serif; font-size: 15px; font-weight: 500;
cursor: pointer; transition: opacity 0.2s;
}
.save-btn:active { opacity: 0.85; }
.reset-btn {
width: 100%; border: 1.5px solid var(–blush); background: none;
color: var(–text-light); border-radius: 16px; padding: 10px;
font-family: ‘DM Sans’, sans-serif; font-size: 13px; cursor: pointer;
}

/* WEEK VIEW */
.view-pane { display: none; }
.view-pane.active { display: block; }
.week-grid { padding: 8px 20px; display: flex; flex-direction: column; gap: 10px; }
.week-day-card { background: white; border-radius: 16px; overflow: hidden; box-shadow: 0 2px 12px rgba(61,43,31,0.05); }
.week-day-header { background: var(–warm); padding: 12px 16px; display: flex; align-items: center; justify-content: space-between; cursor: pointer; }
.week-day-name { font-family: ‘Playfair Display’, serif; font-size: 16px; font-weight: 600; }
.week-day-name.oggi-label { color: var(–fuchsia); }
.week-expand-icon { font-size: 12px; color: var(–text-light); transition: transform 0.3s; }
.week-day-card.expanded .week-expand-icon { transform: rotate(180deg); }
.week-day-content { display: none; padding: 12px 16px; }
.week-day-card.expanded .week-day-content { display: block; }
.week-meal-row { padding: 8px 0; border-bottom: 1px solid var(–cream); }
.week-meal-row:last-child { border-bottom: none; }
.week-meal-label { font-size: 11px; text-transform: uppercase; letter-spacing: 1.5px; color: var(–rose); font-weight: 500; margin-bottom: 3px; }
.week-meal-items { font-size: 13px; color: var(–text-light); line-height: 1.6; }

/* TOAST */
.toast {
position: fixed; bottom: 100px; left: 50%; transform: translateX(-50%) translateY(20px);
background: var(–dark); color: white; padding: 10px 20px;
border-radius: 20px; font-size: 14px; opacity: 0;
transition: all 0.3s; pointer-events: none; z-index: 200; white-space: nowrap;
}
.toast.show { opacity: 1; transform: translateX(-50%) translateY(0); }
</style>

</head>
<body>
<div class="app">
  <div class="header">
    <div class="header-eyebrow">il tuo piano alimentare</div>
    <h1 class="header-title">La mia <span>dieta</span> &#128151;</h1>
    <div class="live-time" id="liveTime"></div>
    <button class="edit-toggle" id="editToggle" onclick="toggleEditMode()">&#9998; Modifica</button>
  </div>

  <div class="next-meal-section" id="heroSection">
    <div class="next-label">&#9200; prossimo pasto</div>
    <div class="next-meal-name" id="heroMealName"></div>
    <div class="next-day-name" id="heroDayName"></div>
    <ul class="next-items" id="heroItems"></ul>
  </div>

  <div class="tab-row">
    <button class="tab-btn active" id="tabOggi" onclick="showView('oggi')">Oggi</button>
    <button class="tab-btn" id="tabSettimana" onclick="showView('settimana')">Settimana</button>
  </div>

  <div class="view-pane active" id="viewOggi">
    <p class="section-title" id="todayTitle"></p>
    <div class="day-nav" id="dayNav"></div>
    <div class="meals-container" id="mealsContainer"></div>
  </div>

  <div class="view-pane" id="viewSettimana">
    <p class="section-title">Piano settimanale</p>
    <div class="week-grid" id="weekGrid"></div>
  </div>
</div>

<div class="save-bar" id="saveBar">
  <button class="save-btn" onclick="saveChanges()">&#10003; Salva modifiche</button>
  <button class="reset-btn" onclick="resetToDefault()">Ripristina dieta originale</button>
</div>

<div class="toast" id="toast"></div>

<script>
var JS_TO_KEY = ['Domenica','Lunedi','Martedi','Mercoledi','Giovedi','Venerdi','Sabato'];
var KEY_DISPLAY = {
  'Domenica':'Domenica','Lunedi':'Luned\u00ec','Martedi':'Marted\u00ec',
  'Mercoledi':'Mercoled\u00ec','Giovedi':'Gioved\u00ec','Venerdi':'Venerd\u00ec','Sabato':'Sabato'
};
var MEAL_ORDER = ['colazione','spuntino_m','pranzo','spuntino_p','cena'];
var MEAL_META = {
  colazione:  { label: 'Colazione',          icon: '&#9728;',   cls: 'col', time: '07:30' },
  spuntino_m: { label: 'Spuntino Mattutino', icon: '&#127820;', cls: 'spm', time: '10:30' },
  pranzo:     { label: 'Pranzo',             icon: '&#127857;', cls: 'pra', time: '13:00' },
  spuntino_p: { label: 'Spuntino Pom.',      icon: '&#127827;', cls: 'spp', time: '16:30' },
  cena:       { label: 'Cena',               icon: '&#127869;', cls: 'cen', time: '20:00' }
};
var MEAL_CUTOFFS = { colazione: 540, spuntino_m: 720, pranzo: 900, spuntino_p: 1140, cena: 1260 };

function it(name, qty, alt) { return { name: name, qty: qty||'', alt: alt||'' }; }

// ============================================================
// DEFAULT DIET DATA
// ============================================================
var DEFAULT_DIETA = {
  'Lunedi': {
    colazione: { items: [
      it('4 pancarré con marmellata','25g marmellata','opp. barretta mandorle (no frutta secca allo spuntino)'),
      it('Latte','200ml')
    ]},
    spuntino_m: { items: [ it('Banana','200g'), it('Barretta ai frutti rossi','1') ]},
    pranzo: { items: [
      it('Fesa di tacchino','100g'),
      it('Piselli in scatola sgocciolati','150g'),
      it('Mais dolce in scatola','40g'),
      it('Verdura di stagione','200g'),
      it('Pane integrale','50g','opp 3 gallette di riso e mais'),
      it('Olio EVO','15g (3 cucchiaini)')
    ]},
    spuntino_p: { items: [ it('Yogurt greco 0% Fruyo','150g','+ 30g di cereali') ]},
    cena: { items: [
      it('Petto di pollo','200g','opp tacchino 200g, vitello 200g, coscia pollo 160g, lonza maiale 160g, arista 140g, hamburger pollo/tacchino/vitello 150g'),
      it('Verdura di stagione','200g'),
      it('Pane integrale','50g','opp 3 gallette riso e mais, opp pane grattugiato/farina 35g'),
      it('Olio EVO','10g (2 cucchiaini)')
    ]}
  },
  'Martedi': {
    colazione: { items: [ it('Fiocchi di avena','40g'), it('Miele','8g (1 cucchiaino)'), it('Latte','200ml') ]},
    spuntino_m: { items: [ it('Banana','200g'), it('Barretta ai frutti rossi','1') ]},
    pranzo: { items: [
      it('Mozzarella di bufala','120g','opp provola 120g, fiocchi di latte 200g, stracchino 100g, robiola 100g, philadelphia light 100g, feta 120g, ricotta mucca 150g, ricotta bufala 100g'),
      it('Verdura di stagione','200g'),
      it('Fresella integrale','50g'),
      it('Olio EVO','10g (2 cucchiaini)')
    ]},
    spuntino_p: { items: [ it('Frutta di stagione','150g (1 frutto)'), it('Yogurt magro alla frutta','125g') ]},
    cena: { items: [
      it('Calamaro','300g','opp polpo/seppia 300g, merluzzo/cernia/baccala 250g, orata/spigola/dentice/alici 200g, tonno/sgombro/salmone filetto 150g'),
      it('Verdura di stagione','200g'),
      it('Pane integrale','50g','opp 3 gallette riso e mais'),
      it('Olio EVO','10g (2 cucchiaini)')
    ]}
  },
  'Mercoledi': {
    colazione: { items: [
      it('4 pancarré con marmellata','25g marmellata','opp. barretta mandorle (no frutta secca allo spuntino)'),
      it('Latte','200ml')
    ]},
    spuntino_m: { items: [ it('Banana','200g'), it('Barretta ai frutti rossi','1') ]},
    pranzo: { items: [
      it('Pasta di semola','100g','pasta fredda con speck, rucola e parmigiano; opp pasta con verdure/pomodorino'),
      it('Speck','50g','opp bresaola 70g, fesa tacchino 100g, pr. crudo magro 50g, pr. cotto magro 60g, tonno sott olio 80g'),
      it('Parmigiano','10g (1 cucchiaio)'),
      it('Verdura di stagione','200g'),
      it('Olio EVO','10g (2 cucchiaini)')
    ]},
    spuntino_p: { items: [ it('Yogurt greco 0% Fruyo','150g','+ cereali 30g') ]},
    cena: { items: [
      it('Vitello carne magra','200g','vedere alternative lunedi'),
      it('Verdura di stagione','200g'),
      it('Pane integrale','50g','opp 3 gallette riso e mais, opp pane grattugiato/farina 35g'),
      it('Olio EVO','10g (2 cucchiaini)')
    ]}
  },
  'Giovedi': {
    colazione: { items: [ it('Fiocchi di avena','40g'), it('Miele','8g (1 cucchiaino)'), it('Latte','200ml') ]},
    spuntino_m: { items: [ it('Banana','200g'), it('Barretta ai frutti rossi','1') ]},
    pranzo: { items: [
      it('Pasta di semola','70g','pasta fredda salmone e avocado'),
      it('Salmone affumicato','100g','opp 1 scatoletta tonno sgocciolato 80g'),
      it('Verdura di stagione','200g'),
      it('Olio EVO','10g (2 cucchiaini)')
    ]},
    spuntino_p: { items: [ it('Yogurt magro','125g'), it('Frutta di stagione','150g (1 frutto)') ]},
    cena: { items: [
      it('2 Uova intere','120g','alla cocque, sode, in padella antiaderente, come frittata di verdure al forno, insalata con le patate'),
      it('Verdura di stagione','200g'),
      it('Patate','280g','opp pane integrale 50g, opp 3 gallette riso e mais, opp pane grattugiato 35g'),
      it('Olio EVO','10g (2 cucchiaini)')
    ]}
  },
  'Venerdi': {
    colazione: { items: [ it('4 pancarré con marmellata','25g marmellata'), it('Latte','200ml') ]},
    spuntino_m: { items: [ it('Banana','200g'), it('Barretta ai frutti rossi','1') ]},
    pranzo: { items: [
      it('Riso parboiled','100g','insalata di riso, farro, orzo, 3 cereali, quinoa; con condiriso sott aceto o al naturale'),
      it('Tonno sott olio sgocciolato','52g (1 scatola 80g)','opp salmone affumicato 80g, opp gamberetti 150g'),
      it('Mais dolce in scatola','30g'),
      it('Olive nere','12g (circa 5)'),
      it('Verdura di stagione','200g'),
      it('Olio EVO','15g (3 cucchiaini)')
    ]},
    spuntino_p: { items: [ it('Yogurt greco 0% Fruyo','150g','+ cereali 30g') ]},
    cena: { items: [
      it('Orata surgelata','200g','vedere alternative martedi'),
      it('Verdura di stagione','200g'),
      it('Pane integrale','50g','opp 3 gallette riso e mais, opp pane grattugiato/farina 35g'),
      it('Olio EVO','10g (2 cucchiaini)')
    ]}
  },
  'Sabato': {
    colazione: { items: [ it('Fiocchi di avena','40g'), it('Miele','8g (1 cucchiaino)'), it('Latte','200ml') ]},
    spuntino_m: { items: [ it('Banana','200g'), it('Barretta ai frutti rossi','1') ]},
    pranzo: { items: [
      it('Hamburger di pollo','100g','opp fesa tacchino 120g, bresaola 80g, petto di pollo 120g'),
      it('Verdura di stagione','200g'),
      it('Pane integrale','50g','opp 3 gallette riso e mais'),
      it('Olio EVO','10g (2 cucchiaini)')
    ]},
    spuntino_p: { items: [ it('Frutta di stagione','200g (1 frutto)') ]},
    cena: { items: [
      it('Pizza con pomodoro e mozzarella','250g (1 tonda)','opp piadina con affettato + formaggio + verdura; opp panino con hamburger, formaggio e verdura')
    ]}
  },
  'Domenica': {
    colazione: { items: [ it('Fiocchi di avena','40g'), it('Miele','8g (1 cucchiaino)'), it('Latte','200ml') ]},
    pranzo: { items: [ it('Pasto libero!','','1 primo + 1 secondo + 1 contorno - senza pane e senza dolce') ]},
    spuntino_p: { items: [ it('Frutta di stagione','200g (1 frutto)') ]},
    cena: { items: [
      it('Tonno sott olio sgocciolato','52g (1 scatola 80g)','opp fesa di tacchino 100g, opp bresaola 70g'),
      it('Verdura di stagione','200g','insalata mista: pomodori, radicchio, finocchi, carote - no patate, no mais'),
      it('Olio EVO','10g (2 cucchiaini)')
    ]}
  }
};

// ============================================================
// STATE
// ============================================================
var dieta = {};
var editMode = false;
var currentViewDay = null;

function deepCopy(obj) { return JSON.parse(JSON.stringify(obj)); }

function loadDieta() {
  try {
    var saved = localStorage.getItem('mia-dieta-v2');
    if (saved) { dieta = JSON.parse(saved); return; }
  } catch(e) {}
  dieta = deepCopy(DEFAULT_DIETA);
}

function saveDieta() {
  try { localStorage.setItem('mia-dieta-v2', JSON.stringify(dieta)); } catch(e) {}
}

// ============================================================
// EDIT MODE
// ============================================================
function toggleEditMode() {
  editMode = !editMode;
  var btn = document.getElementById('editToggle');
  var bar = document.getElementById('saveBar');
  var hero = document.getElementById('heroSection');
  btn.textContent = editMode ? '&#10005; Esci' : '&#9998; Modifica';
  btn.innerHTML = editMode ? '&#10005; Esci' : '&#9998; Modifica';
  btn.classList.toggle('active', editMode);
  bar.classList.toggle('visible', editMode);
  hero.style.display = editMode ? 'none' : '';
  renderDay(currentViewDay);
}

function saveChanges() {
  // Collect all edits from inputs
  collectEditsFromDOM();
  saveDieta();
  showToast('Salvato! &#10003;');
  toggleEditMode();
  renderHero(new Date());
}

function resetToDefault() {
  if (!confirm('Ripristinare la dieta originale? Tutte le modifiche andranno perse.')) return;
  dieta = deepCopy(DEFAULT_DIETA);
  saveDieta();
  showToast('Dieta ripristinata!');
  toggleEditMode();
  renderHero(new Date());
}

function collectEditsFromDOM() {
  // Walk all edit cards currently rendered and update dieta
  var container = document.getElementById('mealsContainer');
  var cards = container.querySelectorAll('.meal-card[data-meal]');
  for (var c = 0; c < cards.length; c++) {
    var card = cards[c];
    var dayKey = card.getAttribute('data-day');
    var mealKey = card.getAttribute('data-meal');
    var rows = card.querySelectorAll('.edit-item-row[data-idx]');
    var newItems = [];
    for (var r = 0; r < rows.length; r++) {
      var row = rows[r];
      var nameEl = row.querySelector('.name-input');
      var qtyEl = row.querySelector('.qty-input');
      var altEl = card.querySelector('.alt-input[data-idx="' + row.getAttribute('data-idx') + '"]');
      var name = nameEl ? nameEl.value.trim() : '';
      if (!name) continue;
      newItems.push({
        name: name,
        qty: qtyEl ? qtyEl.value.trim() : '',
        alt: altEl ? altEl.value.trim() : ''
      });
    }
    if (!dieta[dayKey]) dieta[dayKey] = {};
    if (!dieta[dayKey][mealKey]) dieta[dayKey][mealKey] = { items: [] };
    dieta[dayKey][mealKey].items = newItems;
  }
}

function addItem(dayKey, mealKey) {
  collectEditsFromDOM();
  if (!dieta[dayKey][mealKey]) dieta[dayKey][mealKey] = { items: [] };
  dieta[dayKey][mealKey].items.push({ name: '', qty: '', alt: '' });
  renderDay(currentViewDay);
  // Focus last name input
  setTimeout(function() {
    var inputs = document.querySelectorAll('.name-input');
    if (inputs.length) inputs[inputs.length-1].focus();
  }, 50);
}

function deleteItem(dayKey, mealKey, idx) {
  collectEditsFromDOM();
  dieta[dayKey][mealKey].items.splice(idx, 1);
  renderDay(currentViewDay);
}

// ============================================================
// CLOCK & HERO
// ============================================================
function updateClock() {
  var now = new Date();
  var days = ['Domenica','Luned\u00ec','Marted\u00ec','Mercoled\u00ec','Gioved\u00ec','Venerd\u00ec','Sabato'];
  var hh = String(now.getHours()).padStart(2,'0');
  var mm = String(now.getMinutes()).padStart(2,'0');
  document.getElementById('liveTime').textContent = days[now.getDay()] + ' \u00b7 ' + hh + ':' + mm;
}

function getCurrentMealKey(minutes) {
  for (var i = 0; i < MEAL_ORDER.length; i++) {
    if (minutes < MEAL_CUTOFFS[MEAL_ORDER[i]]) return MEAL_ORDER[i];
  }
  return null;
}

function getNextMealInfo(now) {
  var minutes = now.getHours()*60 + now.getMinutes();
  var todayKey = JS_TO_KEY[now.getDay()];
  var mealKey = getCurrentMealKey(minutes);
  if (mealKey && dieta[todayKey] && dieta[todayKey][mealKey]) {
    return { dayKey: todayKey, mealKey: mealKey, isToday: true };
  }
  return { dayKey: JS_TO_KEY[(now.getDay()+1)%7], mealKey: 'colazione', isToday: false };
}

function renderHero(now) {
  var info = getNextMealInfo(now);
  var meta = MEAL_META[info.mealKey];
  var meal = dieta[info.dayKey] && dieta[info.dayKey][info.mealKey];
  document.getElementById('heroMealName').innerHTML = meta.icon + ' ' + meta.label;
  document.getElementById('heroDayName').textContent =
    (info.isToday ? 'Oggi \u00b7 ' : 'Domani \u00b7 ') + KEY_DISPLAY[info.dayKey];
  var ul = document.getElementById('heroItems');
  ul.innerHTML = '';
  if (meal) {
    for (var i = 0; i < meal.items.length; i++) {
      var item = meal.items[i];
      var li = document.createElement('li');
      li.className = 'next-item';
      li.innerHTML = '<span class="next-item-dot"></span><span><strong>' + esc(item.name) + '</strong>'
        + (item.qty ? ' &mdash; ' + esc(item.qty) : '')
        + (item.alt ? '<em class="next-item-alt">&rarr; ' + esc(item.alt) + '</em>' : '')
        + '</span>';
      ul.appendChild(li);
    }
  }
}

// ============================================================
// RENDER DAY
// ============================================================
function renderDayNav(selectedKey) {
  var nav = document.getElementById('dayNav');
  nav.innerHTML = '';
  var ordered = ['Lunedi','Martedi','Mercoledi','Giovedi','Venerdi','Sabato','Domenica'];
  for (var i = 0; i < ordered.length; i++) {
    var key = ordered[i];
    var btn = document.createElement('button');
    btn.className = 'day-btn' + (key === selectedKey ? ' active' : '');
    btn.textContent = KEY_DISPLAY[key].substring(0,3);
    btn.setAttribute('data-key', key);
    (function(k) { btn.onclick = function() {
      if (editMode) collectEditsFromDOM();
      currentViewDay = k; renderDay(k);
    }; })(key);
    nav.appendChild(btn);
  }
}

function renderDay(dayKey) {
  var now = new Date();
  var todayKey = JS_TO_KEY[now.getDay()];
  var minutes = now.getHours()*60 + now.getMinutes();
  var currentMealKey = (dayKey === todayKey) ? getCurrentMealKey(minutes) : null;

  document.getElementById('todayTitle').textContent =
    (dayKey === todayKey ? 'Oggi \u2014 ' : '') + KEY_DISPLAY[dayKey];

  document.querySelectorAll('.day-btn').forEach(function(b) {
    b.classList.toggle('active', b.getAttribute('data-key') === dayKey);
  });

  var container = document.getElementById('mealsContainer');
  container.innerHTML = '';
  var dayData = dieta[dayKey] || {};

  for (var m = 0; m < MEAL_ORDER.length; m++) {
    var mealKey = MEAL_ORDER[m];
    var meal = dayData[mealKey];
    if (!meal && !editMode) continue;
    if (!meal) meal = { items: [] };
    var meta = MEAL_META[mealKey];
    var isCurrent = (mealKey === currentMealKey);

    var card = document.createElement('div');
    card.className = 'meal-card' + (editMode ? ' edit-mode-card' : (isCurrent ? ' current-meal' : ''));
    card.setAttribute('data-day', dayKey);
    card.setAttribute('data-meal', mealKey);

    var headerBadge = editMode ? '' :
      (isCurrent ? '<span class="current-badge">&#9679; ora</span>' : '<span class="meal-time-badge">' + meta.time + '</span>');

    var bodyHtml = '<div class="meal-card-header">'
      + '<div class="meal-icon-name">'
      + '<div class="meal-icon ' + meta.cls + '">' + meta.icon + '</div>'
      + '<div class="meal-name-text">' + meta.label + '</div>'
      + '</div>' + headerBadge + '</div>';

    if (editMode) {
      bodyHtml += '<ul class="edit-items-list">';
      for (var ii = 0; ii < meal.items.length; ii++) {
        var item = meal.items[ii];
        bodyHtml += '<li>'
          + '<div class="edit-item-row" data-idx="' + ii + '">'
          + '<input class="edit-input name-input" type="text" placeholder="Alimento" value="' + escAttr(item.name) + '">'
          + '<input class="edit-input qty-input" type="text" placeholder="Qtà" value="' + escAttr(item.qty) + '">'
          + '<button class="del-btn" onclick="deleteItem(\'' + dayKey + '\',\'' + mealKey + '\',' + ii + ')">&#10005;</button>'
          + '</div>'
          + '<div class="edit-alt-row">'
          + '<input class="edit-input alt-input" data-idx="' + ii + '" type="text" placeholder="Alternativa (opzionale)" value="' + escAttr(item.alt) + '">'
          + '</div>'
          + '</li>';
      }
      bodyHtml += '</ul>';
      bodyHtml += '<button class="add-item-btn" onclick="addItem(\'' + dayKey + '\',\'' + mealKey + '\')">+ Aggiungi alimento</button>';
    } else {
      bodyHtml += '<ul class="meal-items-list">';
      for (var ii = 0; ii < meal.items.length; ii++) {
        var item = meal.items[ii];
        bodyHtml += '<li class="meal-item-row">'
          + '<div style="flex:1"><div class="item-name"><strong>' + esc(item.name) + '</strong></div>'
          + (item.alt ? '<div class="item-alt">&rarr; ' + esc(item.alt) + '</div>' : '')
          + '</div>'
          + (item.qty ? '<span class="item-qty">' + esc(item.qty) + '</span>' : '')
          + '</li>';
      }
      bodyHtml += '</ul>';
    }

    card.innerHTML = bodyHtml;
    container.appendChild(card);
  }
}

// ============================================================
// WEEK VIEW
// ============================================================
function renderWeek() {
  var now = new Date();
  var todayKey = JS_TO_KEY[now.getDay()];
  var grid = document.getElementById('weekGrid');
  grid.innerHTML = '';
  var ordered = ['Lunedi','Martedi','Mercoledi','Giovedi','Venerdi','Sabato','Domenica'];
  for (var d = 0; d < ordered.length; d++) {
    var key = ordered[d];
    var isToday = (key === todayKey);
    var card = document.createElement('div');
    card.className = 'week-day-card' + (isToday ? ' expanded' : '');
    var mealsHtml = '';
    for (var m = 0; m < MEAL_ORDER.length; m++) {
      var mealKey = MEAL_ORDER[m];
      var meal = dieta[key] && dieta[key][mealKey];
      if (!meal) continue;
      var meta = MEAL_META[mealKey];
      var names = meal.items.map(function(i) { return i.name; }).join(', ');
      mealsHtml += '<div class="week-meal-row">'
        + '<div class="week-meal-label">' + meta.icon + ' ' + meta.label + '</div>'
        + '<div class="week-meal-items">' + esc(names) + '</div></div>';
    }
    card.innerHTML = '<div class="week-day-header" onclick="this.parentElement.classList.toggle(\'expanded\')">'
      + '<span class="week-day-name' + (isToday ? ' oggi-label' : '') + '">' + KEY_DISPLAY[key] + (isToday ? ' &mdash; oggi' : '') + '</span>'
      + '<span class="week-expand-icon">&#9660;</span></div>'
      + '<div class="week-day-content">' + mealsHtml + '</div>';
    grid.appendChild(card);
  }
}

function showView(v) {
  document.getElementById('viewOggi').classList.toggle('active', v==='oggi');
  document.getElementById('viewSettimana').classList.toggle('active', v==='settimana');
  document.getElementById('tabOggi').classList.toggle('active', v==='oggi');
  document.getElementById('tabSettimana').classList.toggle('active', v==='settimana');
  if (v==='settimana') renderWeek();
}

// ============================================================
// UTILS
// ============================================================
function esc(str) {
  return String(str||'').replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;');
}
function escAttr(str) {
  return String(str||'').replace(/&/g,'&amp;').replace(/"/g,'&quot;').replace(/</g,'&lt;');
}

function showToast(msg) {
  var t = document.getElementById('toast');
  t.innerHTML = msg;
  t.classList.add('show');
  setTimeout(function() { t.classList.remove('show'); }, 2200);
}

// ============================================================
// INIT
// ============================================================
function init() {
  loadDieta();
  var now = new Date();
  var todayKey = JS_TO_KEY[now.getDay()];
  currentViewDay = todayKey;
  updateClock();
  setInterval(updateClock, 30000);
  renderHero(now);
  renderDayNav(todayKey);
  renderDay(todayKey);
}

init();
</script>

</body>
</html>
