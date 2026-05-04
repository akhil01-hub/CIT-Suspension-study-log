# Personal Study Tracker

A simple web app for logging study sessions by course. You can track hours, add notes on what you covered, and see a breakdown of time spent per subject. Everything runs in a single HTML file with no external dependencies — just open it in a browser.

## Features

- Log sessions with course name, date, hours, and notes
- Stats overview: total sessions, total hours, course count, average per session, best day
- Hours per course with color-coded progress bars
- Sortable table — click any column header to sort
- Live text search and course filter dropdown
- Delete individual sessions

## How to use

1. Open `index.html` in any browser
2. Fill in the form and click **+ Add Session**
3. Use the search box or the dropdown to filter the table
4. Click a column header to sort by that column

Data lives in memory only — refreshing the page resets everything. See the [Persistence](#persistence) section if you want to save sessions across refreshes.

## JavaScript concepts covered

- Arrays with `.filter()`, `.map()`, `.reduce()`, `.sort()`
- DOM manipulation via `getElementById`, `querySelector`, `innerHTML`, `textContent`
- Event listeners on form elements (`submit`, `click`, `input`, `change`)
- Event delegation — one listener on `<tbody>` handles delete clicks for every row
- Objects to store session data, template literals to build HTML rows
- IIFEs for the date pre-fill and sample data so they run once without polluting global scope

## Removing the sample data

Delete the `seed` block at the bottom of the `<script>` tag:

```js
// sample data — delete this block to start blank
(function seed() {
  const sample = [ ... ];
  sample.forEach(s => sessions.push({ id: nextId++, ...s }));
  render();
})();
```

## Persistence

To keep sessions after a page refresh, swap the in-memory array for localStorage:

```js
let sessions = JSON.parse(localStorage.getItem('studySessions') || '[]');

function persist() {
  localStorage.setItem('studySessions', JSON.stringify(sessions));
}
```

Call `persist()` inside `render()` and sessions will survive a refresh.

## Full source

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Personal Study Tracker</title>
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    :root {
      --bg:        #0f1117;
      --surface:   #1a1d27;
      --border:    #2a2d3e;
      --accent:    #6c63ff;
      --accent2:   #48cfad;
      --text:      #e2e8f0;
      --muted:     #8892a4;
      --danger:    #fc5c65;
      --row-even:  #1e2130;
      --row-odd:   #1a1d27;
    }

    body {
      font-family: 'Segoe UI', system-ui, sans-serif;
      background: var(--bg);
      color: var(--text);
      min-height: 100vh;
      padding: 0 0 60px;
    }

    /* header */
    header {
      background: linear-gradient(135deg, #1a1d27 0%, #12141f 100%);
      border-bottom: 1px solid var(--border);
      padding: 28px 40px 24px;
      display: flex;
      align-items: flex-end;
      gap: 16px;
    }
    header .logo {
      width: 42px; height: 42px;
      background: var(--accent);
      border-radius: 10px;
      display: grid; place-items: center;
      font-size: 22px;
      flex-shrink: 0;
    }
    header h1 { font-size: 1.6rem; font-weight: 700; letter-spacing: -.5px; }
    header p  { font-size: .85rem; color: var(--muted); margin-top: 2px; }

    /* layout */
    main {
      max-width: 1100px;
      margin: 0 auto;
      padding: 32px 24px 0;
      display: grid;
      gap: 28px;
    }

    /* card */
    .card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 14px;
      padding: 28px 28px 24px;
    }
    .card-title {
      font-size: .7rem;
      font-weight: 700;
      letter-spacing: 1.5px;
      text-transform: uppercase;
      color: var(--accent);
      margin-bottom: 20px;
    }

    /* form */
    .form-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
      gap: 14px;
    }
    .field { display: flex; flex-direction: column; gap: 6px; }
    .field.full { grid-column: 1 / -1; }
    label { font-size: .78rem; color: var(--muted); font-weight: 500; }

    input, select, textarea {
      background: var(--bg);
      border: 1px solid var(--border);
      border-radius: 8px;
      color: var(--text);
      font-size: .9rem;
      padding: 9px 12px;
      outline: none;
      transition: border-color .2s;
      font-family: inherit;
    }
    input:focus, select:focus, textarea:focus {
      border-color: var(--accent);
      box-shadow: 0 0 0 3px rgba(108,99,255,.15);
    }
    textarea { resize: vertical; min-height: 72px; }
    select option { background: var(--surface); }

    .btn {
      padding: 10px 24px;
      border: none;
      border-radius: 8px;
      font-size: .9rem;
      font-weight: 600;
      cursor: pointer;
      transition: opacity .2s, transform .1s;
    }
    .btn:hover  { opacity: .88; }
    .btn:active { transform: scale(.97); }
    .btn-primary { background: var(--accent); color: #fff; }
    .btn-ghost   {
      background: transparent;
      border: 1px solid var(--border);
      color: var(--muted);
    }
    .btn-danger  { background: var(--danger); color: #fff; }
    .form-actions {
      display: flex; gap: 10px; justify-content: flex-end;
      margin-top: 18px;
    }

    /* stats strip */
    .stats-strip {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(140px, 1fr));
      gap: 14px;
    }
    .stat {
      background: var(--bg);
      border: 1px solid var(--border);
      border-radius: 10px;
      padding: 16px 18px;
      display: flex;
      flex-direction: column;
      gap: 4px;
    }
    .stat-label { font-size: .72rem; color: var(--muted); text-transform: uppercase; letter-spacing: 1px; }
    .stat-value { font-size: 1.6rem; font-weight: 700; color: var(--accent2); line-height: 1; }
    .stat-sub   { font-size: .75rem; color: var(--muted); }

    /* course summary */
    .summary-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
      gap: 12px;
    }
    .course-card {
      background: var(--bg);
      border: 1px solid var(--border);
      border-radius: 10px;
      padding: 14px 16px;
    }
    .course-card-name {
      font-size: .82rem;
      font-weight: 600;
      color: var(--text);
      margin-bottom: 6px;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }
    .course-bar-wrap {
      height: 5px;
      background: var(--border);
      border-radius: 99px;
      overflow: hidden;
      margin-bottom: 6px;
    }
    .course-bar {
      height: 100%;
      background: linear-gradient(90deg, var(--accent), var(--accent2));
      border-radius: 99px;
      transition: width .5s ease;
    }
    .course-meta {
      display: flex; justify-content: space-between;
      font-size: .75rem; color: var(--muted);
    }

    /* table */
    .table-controls {
      display: flex; gap: 10px; align-items: center;
      flex-wrap: wrap;
      margin-bottom: 18px;
    }
    .table-controls input,
    .table-controls select { flex: 1; min-width: 140px; }
    .record-count { font-size: .8rem; color: var(--muted); margin-left: auto; white-space: nowrap; }

    .table-wrap { overflow-x: auto; border-radius: 10px; border: 1px solid var(--border); }
    table { width: 100%; border-collapse: collapse; font-size: .875rem; }
    thead th {
      background: #12141f;
      padding: 11px 14px;
      text-align: left;
      font-size: .7rem;
      font-weight: 700;
      letter-spacing: 1px;
      text-transform: uppercase;
      color: var(--muted);
      white-space: nowrap;
    }
    thead th.sortable { cursor: pointer; user-select: none; }
    thead th.sortable:hover { color: var(--text); }
    thead th .sort-icon { margin-left: 4px; opacity: .5; }
    thead th.sorted .sort-icon { opacity: 1; color: var(--accent); }

    tbody tr { border-top: 1px solid var(--border); transition: background .15s; }
    tbody tr:nth-child(even) { background: var(--row-even); }
    tbody tr:nth-child(odd)  { background: var(--row-odd); }
    tbody tr:hover { background: #22273a; }
    td { padding: 11px 14px; vertical-align: top; }

    .badge {
      display: inline-block;
      padding: 3px 9px;
      border-radius: 99px;
      font-size: .72rem;
      font-weight: 600;
    }
    .notes-cell { max-width: 280px; color: var(--muted); font-size: .82rem; }
    .hours-cell { font-weight: 700; color: var(--accent2); }

    .btn-del {
      background: none;
      border: none;
      color: var(--muted);
      cursor: pointer;
      font-size: 1rem;
      padding: 2px 6px;
      border-radius: 5px;
      transition: color .2s, background .2s;
    }
    .btn-del:hover { color: var(--danger); background: rgba(252,92,101,.1); }

    .empty-state {
      text-align: center;
      padding: 48px 24px;
      color: var(--muted);
    }
    .empty-state .icon { font-size: 2.4rem; margin-bottom: 10px; }
    .empty-state p { font-size: .9rem; }

    /* toast */
    #toast {
      position: fixed;
      bottom: 28px; left: 50%;
      transform: translateX(-50%) translateY(20px);
      background: #2d3150;
      border: 1px solid var(--accent);
      color: var(--text);
      padding: 10px 22px;
      border-radius: 99px;
      font-size: .85rem;
      font-weight: 500;
      opacity: 0;
      pointer-events: none;
      transition: opacity .25s, transform .25s;
      z-index: 100;
    }
    #toast.show {
      opacity: 1;
      transform: translateX(-50%) translateY(0);
    }

    @media (max-width: 600px) {
      header { padding: 20px 18px 16px; }
      main   { padding: 20px 14px 0; }
      .card  { padding: 20px 16px 18px; }
    }
  </style>
</head>
<body>

<header>
  <div class="logo">📚</div>
  <div>
    <h1>Study Tracker</h1>
    <p>Log sessions · Track progress · Stay consistent</p>
  </div>
</header>

<main>

  <div class="card">
    <div class="card-title">Log a Study Session</div>
    <form id="sessionForm">
      <div class="form-grid">
        <div class="field">
          <label for="course">Course / Subject *</label>
          <input id="course" type="text" placeholder="e.g. JavaScript Basics" required />
        </div>
        <div class="field">
          <label for="date">Date *</label>
          <input id="date" type="date" required />
        </div>
        <div class="field">
          <label for="hours">Hours Studied *</label>
          <input id="hours" type="number" placeholder="e.g. 1.5" min="0.1" max="24" step="0.25" required />
        </div>
        <div class="field full">
          <label for="notes">What I Learned</label>
          <textarea id="notes" placeholder="Summarize what you covered or understood today..."></textarea>
        </div>
      </div>
      <div class="form-actions">
        <button type="button" class="btn btn-ghost" id="clearBtn">Clear</button>
        <button type="submit" class="btn btn-primary">＋ Add Session</button>
      </div>
    </form>
  </div>

  <div class="stats-strip" id="statsStrip">
    <div class="stat">
      <span class="stat-label">Total Sessions</span>
      <span class="stat-value" id="statSessions">0</span>
      <span class="stat-sub">logged</span>
    </div>
    <div class="stat">
      <span class="stat-label">Total Hours</span>
      <span class="stat-value" id="statHours">0</span>
      <span class="stat-sub">studied</span>
    </div>
    <div class="stat">
      <span class="stat-label">Courses</span>
      <span class="stat-value" id="statCourses">0</span>
      <span class="stat-sub">tracked</span>
    </div>
    <div class="stat">
      <span class="stat-label">Avg / Session</span>
      <span class="stat-value" id="statAvg">—</span>
      <span class="stat-sub">hours</span>
    </div>
    <div class="stat">
      <span class="stat-label">Best Day</span>
      <span class="stat-value" id="statBest">—</span>
      <span class="stat-sub" id="statBestDate"></span>
    </div>
  </div>

  <div class="card" id="summaryCard">
    <div class="card-title">Hours per Course</div>
    <div class="summary-grid" id="summaryGrid">
      <p style="color:var(--muted);font-size:.85rem;">Add your first session to see the breakdown.</p>
    </div>
  </div>

  <div class="card">
    <div class="card-title">All Sessions</div>
    <div class="table-controls">
      <input id="filterText" type="text" placeholder="Search course or notes..." />
      <select id="filterCourse">
        <option value="">All courses</option>
      </select>
      <span class="record-count" id="recordCount"></span>
    </div>
    <div class="table-wrap">
      <table>
        <thead>
          <tr>
            <th class="sortable" data-col="course">Course <span class="sort-icon">↕</span></th>
            <th class="sortable" data-col="date">Date <span class="sort-icon">↕</span></th>
            <th class="sortable" data-col="hours">Hours <span class="sort-icon">↕</span></th>
            <th>What I Learned</th>
            <th></th>
          </tr>
        </thead>
        <tbody id="sessionBody"></tbody>
      </table>
    </div>
  </div>

</main>

<div id="toast"></div>

<script>
  let sessions = []; // { id, course, date, hours, notes }
  let sortCol = 'date';
  let sortDir = -1; // -1 desc, 1 asc
  let nextId = 1;

  const COLORS = [
    '#6c63ff', '#48cfad', '#fc5c65', '#ffd32a',
    '#45aaf2', '#fd9644', '#a55eea', '#26de81',
  ];
  const courseColorMap = {};

  function getColor(course) {
    if (!courseColorMap[course]) {
      const idx = Object.keys(courseColorMap).length % COLORS.length;
      courseColorMap[course] = COLORS[idx];
    }
    return courseColorMap[course];
  }

  function fmtDate(iso) {
    if (!iso) return '';
    const [y, m, d] = iso.split('-');
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
                    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return `${months[+m - 1]} ${+d}, ${y}`;
  }

  function showToast(msg) {
    const t = document.getElementById('toast');
    t.textContent = msg;
    t.classList.add('show');
    setTimeout(() => t.classList.remove('show'), 2200);
  }

  function courseHours() {
    const map = {};
    sessions.forEach(s => {
      map[s.course] = (map[s.course] || 0) + s.hours;
    });
    return map;
  }

  function uniqueCourses() {
    return [...new Set(sessions.map(s => s.course))].sort();
  }

  function updateStats() {
    const total = sessions.reduce((a, s) => a + s.hours, 0);
    const avg = sessions.length ? total / sessions.length : 0;

    const dayMap = {};
    sessions.forEach(s => {
      dayMap[s.date] = (dayMap[s.date] || 0) + s.hours;
    });
    let bestDate = null, bestHrs = 0;
    Object.entries(dayMap).forEach(([d, h]) => {
      if (h > bestHrs) { bestHrs = h; bestDate = d; }
    });

    document.getElementById('statSessions').textContent = sessions.length;
    document.getElementById('statHours').textContent = total.toFixed(1);
    document.getElementById('statCourses').textContent = uniqueCourses().length;
    document.getElementById('statAvg').textContent = sessions.length ? avg.toFixed(1) : '—';
    document.getElementById('statBest').textContent = bestHrs ? bestHrs.toFixed(1) : '—';
    document.getElementById('statBestDate').textContent = bestDate ? fmtDate(bestDate) : '';
  }

  function updateSummary() {
    const grid = document.getElementById('summaryGrid');
    const map = courseHours();
    const entries = Object.entries(map).sort((a, b) => b[1] - a[1]);
    const maxHrs = entries.length ? entries[0][1] : 1;

    if (entries.length === 0) {
      grid.innerHTML = '<p style="color:var(--muted);font-size:.85rem;">Add your first session to see the breakdown.</p>';
      return;
    }

    grid.innerHTML = entries.map(([course, hrs]) => {
      const pct = (hrs / maxHrs * 100).toFixed(1);
      const color = getColor(course);
      const count = sessions.filter(s => s.course === course).length;
      return `
        <div class="course-card">
          <div class="course-card-name" title="${course}">${course}</div>
          <div class="course-bar-wrap">
            <div class="course-bar" style="width:${pct}%;background:${color}"></div>
          </div>
          <div class="course-meta">
            <span>${hrs.toFixed(1)} hrs</span>
            <span>${count} session${count !== 1 ? 's' : ''}</span>
          </div>
        </div>`;
    }).join('');
  }

  function updateFilterDropdown() {
    const sel = document.getElementById('filterCourse');
    const prev = sel.value;
    sel.innerHTML = '<option value="">All courses</option>' +
      uniqueCourses().map(c => `<option value="${c}">${c}</option>`).join('');
    sel.value = uniqueCourses().includes(prev) ? prev : '';
  }

  function filteredSessions() {
    const text = document.getElementById('filterText').value.toLowerCase().trim();
    const course = document.getElementById('filterCourse').value;

    return sessions
      .filter(s => {
        const matchCourse = !course || s.course === course;
        const matchText = !text ||
          s.course.toLowerCase().includes(text) ||
          s.notes.toLowerCase().includes(text);
        return matchCourse && matchText;
      })
      .sort((a, b) => {
        let av = a[sortCol], bv = b[sortCol];
        if (typeof av === 'string') av = av.toLowerCase();
        if (typeof bv === 'string') bv = bv.toLowerCase();
        return av < bv ? -sortDir : av > bv ? sortDir : 0;
      });
  }

  function renderTable() {
    const rows = filteredSessions();
    const tbody = document.getElementById('sessionBody');

    document.getElementById('recordCount').textContent =
      `${rows.length} of ${sessions.length} session${sessions.length !== 1 ? 's' : ''}`;

    if (rows.length === 0) {
      tbody.innerHTML = `
        <tr><td colspan="5">
          <div class="empty-state">
            <div class="icon">🔍</div>
            <p>${sessions.length === 0 ? 'No sessions logged yet. Add your first one above!' : 'No sessions match your filter.'}</p>
          </div>
        </td></tr>`;
      return;
    }

    tbody.innerHTML = rows.map(s => {
      const color = getColor(s.course);
      return `
        <tr>
          <td>
            <span class="badge" style="background:${color}22;color:${color}">${s.course}</span>
          </td>
          <td>${fmtDate(s.date)}</td>
          <td class="hours-cell">${s.hours.toFixed(1)}</td>
          <td class="notes-cell">${s.notes || '<span style="opacity:.4">—</span>'}</td>
          <td>
            <button class="btn-del" data-id="${s.id}" title="Delete">✕</button>
          </td>
        </tr>`;
    }).join('');
  }

  function updateSortHeaders() {
    document.querySelectorAll('thead th.sortable').forEach(th => {
      th.classList.remove('sorted');
      const icon = th.querySelector('.sort-icon');
      if (th.dataset.col === sortCol) {
        th.classList.add('sorted');
        icon.textContent = sortDir === -1 ? '↓' : '↑';
      } else {
        icon.textContent = '↕';
      }
    });
  }

  function render() {
    updateStats();
    updateSummary();
    updateFilterDropdown();
    updateSortHeaders();
    renderTable();
  }

  document.getElementById('sessionForm').addEventListener('submit', function(e) {
    e.preventDefault();
    const course = document.getElementById('course').value.trim();
    const date = document.getElementById('date').value;
    const hours = parseFloat(document.getElementById('hours').value);
    const notes = document.getElementById('notes').value.trim();

    if (!course || !date || isNaN(hours) || hours <= 0) return;

    sessions.push({ id: nextId++, course, date, hours, notes });
    render();
    showToast(`Session added — ${hours.toFixed(1)} hrs on ${course}`);

    document.getElementById('hours').value = '';
    document.getElementById('notes').value = '';
    document.getElementById('course').focus();
  });

  document.getElementById('clearBtn').addEventListener('click', function() {
    document.getElementById('sessionForm').reset();
  });

  // single listener handles delete for all rows
  document.getElementById('sessionBody').addEventListener('click', function(e) {
    const btn = e.target.closest('.btn-del');
    if (!btn) return;
    const id = parseInt(btn.dataset.id);
    sessions = sessions.filter(s => s.id !== id);
    const remaining = new Set(sessions.map(s => s.course));
    Object.keys(courseColorMap).forEach(c => {
      if (!remaining.has(c)) delete courseColorMap[c];
    });
    render();
    showToast('Session deleted.');
  });

  document.querySelectorAll('thead th.sortable').forEach(th => {
    th.addEventListener('click', function() {
      if (sortCol === this.dataset.col) {
        sortDir *= -1;
      } else {
        sortCol = this.dataset.col;
        sortDir = this.dataset.col === 'date' ? -1 : 1;
      }
      updateSortHeaders();
      renderTable();
    });
  });

  document.getElementById('filterText').addEventListener('input', renderTable);
  document.getElementById('filterCourse').addEventListener('change', renderTable);

  (function setToday() {
    const today = new Date();
    document.getElementById('date').value = today.toISOString().split('T')[0];
  })();

  // sample data — delete this block to start blank
  (function seed() {
    const sample = [
      { course: 'JavaScript Basics', date: '2026-04-20', hours: 2,   notes: 'Variables, data types, and basic operators.' },
      { course: 'JavaScript Basics', date: '2026-04-22', hours: 1.5, notes: 'Functions, scope, and the call stack.' },
      { course: 'HTML & CSS',        date: '2026-04-23', hours: 1,   notes: 'Flexbox and CSS Grid layout models.' },
      { course: 'JavaScript Basics', date: '2026-04-25', hours: 2.5, notes: 'DOM manipulation and querySelector.' },
      { course: 'HTML & CSS',        date: '2026-04-26', hours: 1,   notes: 'Responsive design and media queries.' },
      { course: 'Algorithms',        date: '2026-04-28', hours: 3,   notes: 'Binary search and Big-O notation.' },
      { course: 'JavaScript Basics', date: '2026-04-30', hours: 2,   notes: 'Event listeners and the event object.' },
      { course: 'Algorithms',        date: '2026-05-01', hours: 1.5, notes: 'Sorting algorithms: bubble and insertion sort.' },
    ];
    sample.forEach(s => sessions.push({ id: nextId++, ...s }));
    render();
  })();
</script>
</body>
</html>
```
