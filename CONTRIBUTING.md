<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover" />
<meta name="color-scheme" content="light dark" />
<link rel="icon" href="data:," />
<title>Simple Interest Calculator</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,700;9..144,800&family=Inter:wght@400;500;600;700&family=JetBrains+Mono:wght@500;700&display=swap" rel="stylesheet">
<style>
  :root{
    --bg:#f3f5f1;
    --surface:#ffffff;
    --surface-2:#eef2ec;
    --ink:#14211c;
    --muted:#5b6b62;
    --line:#dde4dc;
    --accent:#0e6b4f;
    --accent-ink:#ffffff;
    --accent-soft:#e0f0e8;
    --gold:#c49a2b;
    --gold-soft:#fdf3d7;
    --danger:#b42318;
    --danger-bg:#fef3f2;
    --shadow:0 12px 32px rgba(20,33,28,.08), 0 2px 8px rgba(20,33,28,.06);
    --radius:18px;
  }
  @media (prefers-color-scheme: dark){
    :root{
      --bg:#0f1713;
      --surface:#18221d;
      --surface-2:#1e2b24;
      --ink:#eef4f0;
      --muted:#a7b8ad;
      --line:#2a3a31;
      --accent:#2ec48a;
      --accent-ink:#07130e;
      --accent-soft:#16382a;
      --gold:#e6c15a;
      --gold-soft:#2e2a16;
      --danger:#ff9a8a;
      --danger-bg:#3a1f1c;
      --shadow:0 12px 32px rgba(0,0,0,.35);
    }
  }
  *{box-sizing:border-box}
  html{scroll-behavior:smooth}
  body{
    margin:0;
    background:var(--bg);
    color:var(--ink);
    font-family:Inter, system-ui, -apple-system, Segoe UI, Roboto, sans-serif;
    line-height:1.5;
    -webkit-font-smoothing:antialiased;
  }
  button, input{font:inherit}
  button, input{min-height:48px}
  .wrap{max-width:760px;margin:0 auto;padding:28px 18px 40px}
  @media(min-width:720px){.wrap{padding:44px 24px 56px}}

  /* Header */
  .eyebrow{
    display:inline-flex;align-items:center;gap:8px;
    font-size:12px;letter-spacing:.14em;text-transform:uppercase;font-weight:700;color:var(--accent);
  }
  .eyebrow::before{content:"";width:28px;height:2px;background:var(--accent);display:inline-block}
  h1{
    font-family:Fraunces, Georgia, serif;
    font-size:clamp(36px,6vw,54px);
    line-height:.95;letter-spacing:-.02em;
    margin:12px 0 10px;font-weight:800;
  }
  .lead{color:var(--muted);font-size:17px;max-width:56ch;margin:0}
  .byline{
    margin-top:16px;display:flex;flex-wrap:wrap;gap:10px;align-items:center;
    font-size:14px;color:var(--muted)
  }
  .byline strong{color:var(--ink)}
  .avatar{
    width:36px;height:36px;border-radius:50%;background:var(--accent);color:var(--accent-ink);
    display:grid;place-items:center;font-weight:800;font-size:13px;letter-spacing:.02em;flex:none
  }

  /* Formula strip */
  .formula{
    margin-top:26px;background:var(--ink);color:#fff;border-radius:16px;
    padding:18px 18px 16px;display:grid;gap:12px;
  }
  @media(prefers-color-scheme: dark){.formula{background:#eef4f0;color:#14211c}}
  .formula-main{
    font-family:"JetBrains Mono", ui-monospace, monospace;
    font-size:clamp(18px,3.4vw,24px);font-weight:700;letter-spacing:-.02em;text-align:center;
    padding:6px 0 2px;
  }
  .formula-main span{opacity:.55;font-weight:500}
  .legend{display:grid;grid-template-columns:1fr 1fr 1fr;gap:10px}
  @media(max-width:520px){.legend{grid-template-columns:1fr}}
  .legend div{font-size:13px;line-height:1.4;opacity:.92;text-align:center;padding:8px 6px;border:1px solid rgba(255,255,255,.18);border-radius:10px}
  @media(prefers-color-scheme: dark){.legend div{border-color:rgba(0,0,0,.14)}}
  .legend b{display:block;font-size:14px}

  /* Card */
  .card{
    margin-top:18px;background:var(--surface);border:1px solid var(--line);
    border-radius:var(--radius);box-shadow:var(--shadow);overflow:hidden;
  }
  .card-head{padding:20px 20px 0}
  .card-head h2{margin:0;font-size:18px;letter-spacing:-.01em}
  .card-head p{margin:4px 0 0;color:var(--muted);font-size:14px}
  form{padding:18px 20px 20px}
  .grid{display:grid;gap:16px}
  @media(min-width:640px){.grid{grid-template-columns:1fr 1fr 1fr}}
  label{display:block;font-size:13px;font-weight:600;letter-spacing:.01em;margin-bottom:7px}
  label small{display:block;font-weight:400;color:var(--muted);margin-top:1px;letter-spacing:0}
  .field{position:relative}
  .prefix,.suffix{
    position:absolute;top:50%;transform:translateY(-50%);font-size:13px;font-weight:600;color:var(--muted);pointer-events:none
  }
  .prefix{left:12px}
  .suffix{right:12px}
  input[type="number"]{
    width:100%;border:1.5px solid var(--line);background:var(--surface);color:var(--ink);
    border-radius:12px;padding:12px 12px 12px 42px;font-size:17px;font-weight:600;outline:none;
    transition:border-color .15s, box-shadow .15s;
    -moz-appearance:textfield;appearance:textfield;
  }
  input[type="number"]::-webkit-outer-spin-button,input[type="number"]::-webkit-inner-spin-button{-webkit-appearance:none;margin:0}
  .field.has-suffix input{padding-left:12px;padding-right:58px}
  .field.has-suffix .prefix{display:none}
  input:focus{border-color:var(--accent);box-shadow:0 0 0 4px var(--accent-soft)}
  input.invalid{border-color:var(--danger)}
  .hint{font-size:12px;color:var(--muted);margin-top:6px}

  .error{
    display:none;margin-top:16px;background:var(--danger-bg);color:var(--danger);
    border:1px solid color-mix(in srgb, var(--danger) 25%, transparent);
    padding:11px 13px;border-radius:10px;font-size:14px;font-weight:500;
  }
  .error.show{display:block}

  .actions{display:flex;gap:10px;margin-top:20px;flex-wrap:wrap}
  .btn{
    border:0;cursor:pointer;border-radius:999px;padding:0 22px;font-weight:700;font-size:15px;
    display:inline-flex;align-items:center;justify-content:center;gap:8px;min-height:50px;
  }
  .btn-primary{background:var(--accent);color:var(--accent-ink);flex:1 1 180px}
  .btn-primary:active{transform:translateY(1px)}
  .btn-ghost{background:transparent;color:var(--ink);border:1.5px solid var(--line);flex:0 1 130px}
  .btn-ghost:hover{border-color:var(--muted)}

  /* Results */
  .results{display:none;border-top:1px dashed var(--line);padding:20px;background:linear-gradient(to bottom, var(--surface-2), var(--surface))}
  .results.show{display:block}
  .results-label{font-size:12px;letter-spacing:.12em;text-transform:uppercase;font-weight:700;color:var(--accent)}
  .result-grid{display:grid;gap:14px;margin-top:12px}
  @media(min-width:600px){.result-grid{grid-template-columns:1fr 1fr}}
  .result-box{background:var(--surface);border:1px solid var(--line);border-radius:14px;padding:16px}
  .result-box.total{background:var(--accent);border-color:var(--accent);color:var(--accent-ink)}
  .result-box .k{font-size:13px;font-weight:600;opacity:.85}
  .result-box .v{font-family:"JetBrains Mono",monospace;font-size:clamp(24px,4vw,30px);font-weight:700;letter-spacing:-.03em;line-height:1.1;margin-top:4px;word-break:break-word}
  .result-box .sub{font-size:13px;margin-top:4px;opacity:.85}
  .breakdown{
    margin-top:14px;background:var(--surface);border:1px solid var(--line);border-radius:12px;padding:13px 14px;
    font-family:"JetBrains Mono",monospace;font-size:14px;line-height:1.6;overflow-wrap:anywhere
  }
  .breakdown b{color:var(--accent)}
  .bar-wrap{margin-top:16px}
  .bar-labels{display:flex;justify-content:space-between;font-size:12px;font-weight:600;color:var(--muted);margin-bottom:7px;gap:12px;flex-wrap:wrap}
  .bar{height:12px;border-radius:999px;overflow:hidden;display:flex;background:var(--line)}
  .bar-principal{background:var(--ink);height:100%}
  .bar-interest{background:var(--gold);height:100%}
  @media(prefers-color-scheme: dark){.bar-principal{background:#eef4f0}}

  /* Example */
  .example{margin-top:18px;background:var(--surface);border:1px solid var(--line);border-radius:var(--radius);padding:20px}
  .example h2{margin:0;font-size:18px}
  .example p{color:var(--muted);font-size:14px;margin:6px 0 0}
  .steps{margin:16px 0 0;padding:0;list-style:none;display:grid;gap:10px}
  .steps li{display:flex;gap:12px;align-items:flex-start;background:var(--surface-2);border-radius:12px;padding:12px 13px;font-size:14px}
  .step-no{width:28px;height:28px;border-radius:50%;background:var(--ink);color:var(--bg);display:grid;place-items:center;font-size:13px;font-weight:800;flex:none;margin-top:1px}
  .steps code{font-family:"JetBrains Mono",monospace;font-weight:700;color:var(--ink)}
  .example .btn{margin-top:16px;width:100%}
  @media(min-width:560px){.example .btn{width:auto}}
  .answer-row{display:grid;gap:10px;margin-top:14px}
  @media(min-width:560px){.answer-row{grid-template-columns:1fr 1fr}}
  .answer{border-radius:12px;padding:13px 14px;font-size:14px}
  .answer.interest{background:var(--gold-soft);border:1px solid color-mix(in srgb, var(--gold) 35%, transparent)}
  .answer.total{background:var(--accent-soft);border:1px solid color-mix(in srgb, var(--accent) 30%, transparent)}
  .answer strong{display:block;font-family:"JetBrains Mono",monospace;font-size:20px;margin-top:2px}

  footer{margin-top:22px;text-align:center;color:var(--muted);font-size:13px;line-height:1.6}
  footer strong{color:var(--ink)}
</style>
</head>
<body>
<main class="wrap">
  <span class="eyebrow">Maths • Finance Basics</span>
  <h1>Simple Interest<br>Calculator</h1>
  <p class="lead">Work out how much interest you earn or pay — in seconds. Enter the principal, rate and time, and get the interest and total amount with the full working shown.</p>
  <div class="byline">
    <span class="avatar" aria-hidden="true">RN</span>
    <span>Created by <strong>Ramna Ghulam Nabi</strong></span>
  </div>

  <section class="formula" aria-label="Formula">
    <div class="formula-main">SI <span>=</span> ( P × R × T ) ÷ 100 &nbsp;&nbsp;·&nbsp;&nbsp; Amount <span>=</span> P + SI</div>
    <div class="legend">
      <div><b>P — Principal</b>The starting amount (Rs.)</div>
      <div><b>R — Rate</b>Interest per year (%)</div>
      <div><b>T — Time</b>Duration in years</div>
    </div>
  </section>

  <section class="card" aria-labelledby="calc-title">
    <div class="card-head">
      <h2 id="calc-title">Enter your values</h2>
      <p>All three fields are required. Time can be in decimals — for example, 1.5 for 18 months.</p>
    </div>

    <form id="calcForm" novalidate>
      <div class="grid">
        <div>
          <label for="principal">Principal <small>Amount you start with</small></label>
          <div class="field">
            <span class="prefix">Rs.</span>
            <input id="principal" name="principal" type="number" inputmode="decimal" min="0" step="any" placeholder="10,000" autocomplete="off">
          </div>
          <div class="hint">e.g. 10,000</div>
        </div>
        <div>
          <label for="rate">Rate of interest <small>Per year</small></label>
          <div class="field has-suffix">
            <input id="rate" name="rate" type="number" inputmode="decimal" min="0" step="any" placeholder="5" autocomplete="off">
            <span class="suffix">% / year</span>
          </div>
          <div class="hint">e.g. 5</div>
        </div>
        <div>
          <label for="time">Time period <small>In years</small></label>
          <div class="field has-suffix">
            <input id="time" name="time" type="number" inputmode="decimal" min="0" step="any" placeholder="3" autocomplete="off">
            <span class="suffix">years</span>
          </div>
          <div class="hint">e.g. 3 — use 0.5 for 6 months</div>
        </div>
      </div>

      <div id="errorBox" class="error" role="alert" aria-live="polite"></div>

      <div class="actions">
        <button type="submit" class="btn btn-primary">Calculate →</button>
        <button type="button" class="btn btn-ghost" id="resetBtn">Reset</button>
      </div>
    </form>

    <div id="results" class="results" aria-live="polite">
      <div class="results-label">Your result</div>
      <div class="result-grid">
        <div class="result-box">
          <div class="k">Simple Interest</div>
          <div class="v" id="interestOut">Rs. 0.00</div>
          <div class="sub" id="interestSub">Interest earned / payable</div>
        </div>
        <div class="result-box total">
          <div class="k">Total Amount</div>
          <div class="v" id="totalOut">Rs. 0.00</div>
          <div class="sub">Principal + Interest</div>
        </div>
      </div>
      <div class="breakdown" id="breakdownOut"></div>
      <div class="bar-wrap" aria-hidden="true">
        <div class="bar-labels"><span id="barPrincipalLabel">Principal</span><span id="barInterestLabel">Interest</span></div>
        <div class="bar"><div class="bar-principal" id="barPrincipal" style="width:80%"></div><div class="bar-interest" id="barInterest" style="width:20%"></div></div>
      </div>
    </div>
  </section>

  <section class="example" aria-labelledby="example-title">
    <h2 id="example-title">Worked example</h2>
    <p>See exactly how the formula works with these numbers — then try it yourself in the calculator above.</p>
    <ol class="steps">
      <li><span class="step-no">1</span><span>Principal <code>P = Rs. 10,000</code>, Rate <code>R = 5%</code> per year, Time <code>T = 3 years</code></span></li>
      <li><span class="step-no">2</span><span>Put the values in the formula: <code>SI = (10,000 × 5 × 3) ÷ 100</code></span></li>
      <li><span class="step-no">3</span><span><code>10,000 × 5 × 3 = 150,000</code>, and <code>150,000 ÷ 100 = 1,500</code></span></li>
      <li><span class="step-no">4</span><span>Total Amount <code>= 10,000 + 1,500 = 11,500</code></span></li>
    </ol>
    <div class="answer-row">
      <div class="answer interest">Simple Interest<strong>Rs. 1,500</strong></div>
      <div class="answer total">Total Amount<strong>Rs. 11,500</strong></div>
    </div>
    <button type="button" class="btn btn-primary" id="tryExampleBtn" style="flex:none">Try this example in the calculator ↑</button>
  </section>

  <footer>
    <p><strong>Simple Interest Calculator</strong> — SI = (P × R × T) ÷ 100<br>Author: <strong>Ramna Ghulam Nabi</strong></p>
  </footer>
</main>

<script>
(function(){
  var form = document.getElementById('calcForm');
  var principalEl = document.getElementById('principal');
  var rateEl = document.getElementById('rate');
  var timeEl = document.getElementById('time');
  var errorBox = document.getElementById('errorBox');
  var results = document.getElementById('results');
  var interestOut = document.getElementById('interestOut');
  var totalOut = document.getElementById('totalOut');
  var interestSub = document.getElementById('interestSub');
  var breakdownOut = document.getElementById('breakdownOut');
  var barPrincipal = document.getElementById('barPrincipal');
  var barInterest = document.getElementById('barInterest');
  var barPrincipalLabel = document.getElementById('barPrincipalLabel');
  var barInterestLabel = document.getElementById('barInterestLabel');
  var resetBtn = document.getElementById('resetBtn');
  var tryExampleBtn = document.getElementById('tryExampleBtn');

  function fmtMoney(n){
    return 'Rs. ' + n.toLocaleString('en-PK', {minimumFractionDigits: 2, maximumFractionDigits: 2});
  }
  function fmtMoneyShort(n){
    // For bar labels / breakdown: no decimals if whole number
    if (Math.round(n) === n) return 'Rs. ' + n.toLocaleString('en-PK');
    return fmtMoney(n);
  }
  function fmtNum(n){
    if (Math.round(n) === n) return n.toLocaleString('en-PK');
    // trim trailing zeros for decimals like 1.5
    return parseFloat(n.toFixed(4)).toLocaleString('en-PK', {maximumFractionDigits: 4});
  }
  function showError(msg, el){
    errorBox.textContent = msg;
    errorBox.classList.add('show');
    [principalEl, rateEl, timeEl].forEach(function(i){ i.classList.remove('invalid'); });
    if (el) { el.classList.add('invalid'); el.focus(); }
    results.classList.remove('show');
  }
  function clearError(){
    errorBox.textContent = '';
    errorBox.classList.remove('show');
    [principalEl, rateEl, timeEl].forEach(function(i){ i.classList.remove('invalid'); });
  }
  function calculate(){
    clearError();
    var pRaw = principalEl.value.trim();
    var rRaw = rateEl.value.trim();
    var tRaw = timeEl.value.trim();

    if (pRaw === '' || rRaw === '' || tRaw === '') {
      var missing = pRaw === '' ? principalEl : (rRaw === '' ? rateEl : timeEl);
      var name = pRaw === '' ? 'Principal' : (rRaw === '' ? 'Rate' : 'Time');
      showError('Please enter the ' + name + ' — all three fields are required.', missing);
      return false;
    }
    var P = parseFloat(pRaw);
    var R = parseFloat(rRaw);
    var T = parseFloat(tRaw);

    if (isNaN(P) || isNaN(R) || isNaN(T)) {
      showError('Please enter valid numbers in all three fields.', principalEl);
      return false;
    }
    if (P <= 0) { showError('Principal must be greater than 0.', principalEl); return false; }
    if (R < 0) { showError('Rate cannot be negative. Enter 0 if there is no interest.', rateEl); return false; }
    if (T <= 0) { showError('Time must be greater than 0.', timeEl); return false; }

    var SI = (P * R * T) / 100;
    var A = P + SI;

    interestOut.textContent = fmtMoney(SI);
    totalOut.textContent = fmtMoney(A);
    interestSub.textContent = 'On ' + fmtMoneyShort(P) + ' at ' + fmtNum(R) + '% for ' + fmtNum(T) + (T === 1 ? ' year' : ' years');

    breakdownOut.innerHTML =
      'SI = (P × R × T) ÷ 100<br>' +
      'SI = (' + fmtNum(P) + ' × ' + fmtNum(R) + ' × ' + fmtNum(T) + ') ÷ 100 = <b>' + fmtMoney(SI) + '</b><br>' +
      'Amount = ' + fmtNum(P) + ' + ' + fmtNum(SI) + ' = <b>' + fmtMoney(A) + '</b>';

    var totalForBar = A > 0 ? A : 1;
    var pPct = Math.max(0, Math.min(100, (P / totalForBar) * 100));
    var iPct = 100 - pPct;
    barPrincipal.style.width = pPct + '%';
    barInterest.style.width = iPct + '%';
    barPrincipalLabel.textContent = 'Principal · ' + fmtMoneyShort(P) + ' (' + pPct.toFixed(1) + '%)';
    barInterestLabel.textContent = 'Interest · ' + fmtMoneyShort(SI) + ' (' + iPct.toFixed(1) + '%)';

    results.classList.add('show');
    // Bring result into view on small screens without jumping on desktop
    setTimeout(function(){
      results.scrollIntoView({behavior:'smooth', block:'nearest'});
    }, 50);
    return true;
  }

  form.addEventListener('submit', function(e){
    e.preventDefault();
    calculate();
  });

  [principalEl, rateEl, timeEl].forEach(function(el){
    el.addEventListener('input', function(){
      el.classList.remove('invalid');
      if (errorBox.classList.contains('show')) {
        // keep error until next calculate if fields still empty, but clear styling cue
      }
    });
  });

  resetBtn.addEventListener('click', function(){
    principalEl.value = '';
    rateEl.value = '';
    timeEl.value = '';
    clearError();
    results.classList.remove('show');
    principalEl.focus();
  });

  tryExampleBtn.addEventListener('click', function(){
    principalEl.value = '10000';
    rateEl.value = '5';
    timeEl.value = '3';
    calculate();
    window.scrollTo({top: 0, behavior: 'smooth'});
    // After scrolling up, ensure results visible — scroll to results after a tick
    setTimeout(function(){
      results.scrollIntoView({behavior:'smooth', block:'center'});
    }, 350);
  });
})();
</script>
</body>
</html>
