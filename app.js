// term-config — interactive features: copy, highlight, filter, progress, persist, asciinema.
(function () {
  const STORE_PREFIX = location.pathname.replace(/[^a-zA-Z0-9]/g, '_');
  const lsKey  = (k) => `tc::${STORE_PREFIX}::${k}`;
  const ls     = {
    get: (k, dflt) => { try { const v = localStorage.getItem(lsKey(k)); return v == null ? dflt : JSON.parse(v); } catch { return dflt; } },
    set: (k, v)   => { try { localStorage.setItem(lsKey(k), JSON.stringify(v)); } catch {} },
  };

  document.addEventListener('DOMContentLoaded', () => {
    enhanceCodeBlocks();
    wireExpandCollapse();
    wirePersistedDetails();
    wireProgressCheckboxes();
    wireFilter();
    mountCasts();
    deepLinkOpenAncestors();
  });

  // ----- code blocks: copy + syntax highlight -----
  function enhanceCodeBlocks() {
    document.querySelectorAll('pre.code').forEach((pre) => {
      // wrap
      const wrap = document.createElement('div');
      wrap.className = 'code-wrap';
      pre.parentNode.insertBefore(wrap, pre);
      wrap.appendChild(pre);

      // highlight
      if (window.hljs) {
        const code = document.createElement('code');
        code.className = 'language-bash';
        code.textContent = pre.textContent.replace(/^\n+/, '');
        pre.textContent = '';
        pre.appendChild(code);
        try { hljs.highlightElement(code); } catch {}
      }

      // copy
      const btn = document.createElement('button');
      btn.className = 'copy-btn';
      btn.type = 'button';
      btn.textContent = 'Copy';
      wrap.appendChild(btn);
      btn.addEventListener('click', async () => {
        try {
          await navigator.clipboard.writeText(pre.innerText);
          btn.textContent = 'Copied';
          btn.classList.add('copied');
          setTimeout(() => { btn.textContent = 'Copy'; btn.classList.remove('copied'); }, 1200);
        } catch {
          const range = document.createRange();
          range.selectNodeContents(pre);
          const sel = window.getSelection();
          sel.removeAllRanges();
          sel.addRange(range);
          btn.textContent = 'Press Cmd-C';
        }
      });
    });
  }

  // ----- expand all / collapse all -----
  function wireExpandCollapse() {
    const all = () => document.querySelectorAll('details');
    const e = document.getElementById('expand-all');
    const c = document.getElementById('collapse-all');
    if (e) e.addEventListener('click', () => all().forEach((d) => { d.open = true;  persistDetail(d); }));
    if (c) c.addEventListener('click', () => all().forEach((d) => { d.open = false; persistDetail(d); }));
  }

  // ----- persist open/closed state per details id -----
  function persistDetail(d) {
    if (!d.id) return;
    const state = ls.get('open', {});
    state[d.id] = d.open;
    ls.set('open', state);
  }
  function wirePersistedDetails() {
    const state = ls.get('open', null);
    document.querySelectorAll('details[id]').forEach((d) => {
      if (state && d.id in state) d.open = state[d.id];
      d.addEventListener('toggle', () => persistDetail(d));
    });
  }

  // ----- progress checkboxes on every details.lesson[id] -----
  function wireProgressCheckboxes() {
    const done = new Set(ls.get('done', []));
    document.querySelectorAll('details.lesson[id]').forEach((lesson) => {
      const summary = lesson.querySelector(':scope > summary');
      if (!summary) return;
      const cb = document.createElement('input');
      cb.type = 'checkbox';
      cb.className = 'done-check';
      cb.title = 'Mark as done';
      cb.checked = done.has(lesson.id);
      if (cb.checked) lesson.classList.add('is-done');
      cb.addEventListener('click', (e) => e.stopPropagation());
      cb.addEventListener('change', () => {
        if (cb.checked) { done.add(lesson.id); lesson.classList.add('is-done'); }
        else            { done.delete(lesson.id); lesson.classList.remove('is-done'); }
        ls.set('done', [...done]);
        updateSectionTallies();
      });
      summary.insertBefore(cb, summary.firstChild.nextSibling);
    });
    updateSectionTallies();
  }
  function updateSectionTallies() {
    document.querySelectorAll('details.section').forEach((section) => {
      const lessons = section.querySelectorAll('details.lesson[id]');
      if (!lessons.length) return;
      const doneCount = section.querySelectorAll('details.lesson.is-done[id]').length;
      const summary = section.querySelector(':scope > summary');
      let tally = summary.querySelector('.progress');
      if (!tally) {
        tally = document.createElement('span');
        tally.className = 'progress';
        summary.appendChild(tally);
      }
      tally.textContent = `${doneCount}/${lessons.length}`;
      tally.classList.toggle('done', doneCount === lessons.length);
    });
  }

  // ----- live filter -----
  function wireFilter() {
    const input = document.getElementById('filter');
    if (!input) return;
    let timer = null;
    input.addEventListener('input', () => {
      clearTimeout(timer);
      timer = setTimeout(() => applyFilter(input.value.trim().toLowerCase()), 80);
    });
    input.addEventListener('keydown', (e) => {
      if (e.key === 'Escape') { input.value = ''; applyFilter(''); input.blur(); }
    });
    document.addEventListener('keydown', (e) => {
      if (e.key === '/' && document.activeElement !== input && !e.metaKey && !e.ctrlKey) {
        e.preventDefault();
        input.focus();
        input.select();
      }
    });
  }
  function applyFilter(q) {
    if (!q) {
      document.querySelectorAll('.hidden-by-filter').forEach((el) => el.classList.remove('hidden-by-filter'));
      return;
    }
    document.querySelectorAll('details').forEach((d) => {
      const match = d.textContent.toLowerCase().includes(q);
      d.classList.toggle('hidden-by-filter', !match);
      if (match) {
        d.open = true;
        let cur = d.parentElement;
        while (cur) {
          if (cur.tagName === 'DETAILS') {
            cur.classList.remove('hidden-by-filter');
            cur.open = true;
          }
          cur = cur.parentElement;
        }
      }
    });
  }

  // ----- asciinema casts -----
  function mountCasts() {
    if (!window.AsciinemaPlayer) return;
    document.querySelectorAll('.cast[data-cast]').forEach((el) => {
      const src = el.dataset.cast;
      fetch(src, { method: 'HEAD' }).then((r) => {
        if (!r.ok) { renderCastPlaceholder(el, src); return; }
        el.innerHTML = '';
        AsciinemaPlayer.create(src, el, {
          theme: 'monokai',
          fit: 'width',
          terminalFontSize: 'small',
          poster: 'npt:0:1',
        });
      }).catch(() => renderCastPlaceholder(el, src));
    });
  }
  function renderCastPlaceholder(el, src) {
    const lesson = el.closest('details.lesson');
    const scriptPath = lesson ? lesson.querySelector('a[href$=".sh"]')?.getAttribute('href') : null;
    const cmd = scriptPath
      ? `asciinema rec -q --idle-time-limit 2 -c "bash ${scriptPath}" ${src}`
      : `asciinema rec -q --idle-time-limit 2 ${src}`;
    el.innerHTML = '';
    const div = document.createElement('div');
    div.className = 'cast-empty';
    const label = document.createElement('span');
    label.innerHTML = `▶ cast not recorded yet → <code>${src}</code>`;
    const btn = document.createElement('button');
    btn.className = 'copy-btn';
    btn.type = 'button';
    btn.textContent = 'Copy record cmd';
    btn.addEventListener('click', async () => {
      await navigator.clipboard.writeText(cmd);
      btn.textContent = 'Copied';
      setTimeout(() => (btn.textContent = 'Copy record cmd'), 1200);
    });
    div.appendChild(label);
    div.appendChild(btn);
    el.appendChild(div);
  }

  // ----- deep-link auto-open -----
  function deepLinkOpenAncestors() {
    const openAncestors = (el) => {
      let cur = el;
      while (cur && cur !== document.body) {
        if (cur.tagName === 'DETAILS') cur.open = true;
        cur = cur.parentElement;
      }
    };
    const handleHash = () => {
      if (!location.hash) return;
      const t = document.querySelector(location.hash);
      if (t) { openAncestors(t); t.scrollIntoView({ behavior: 'smooth', block: 'start' }); }
    };
    handleHash();
    window.addEventListener('hashchange', handleHash);
    document.querySelectorAll('nav.top a[href^="#"]').forEach((a) => {
      a.addEventListener('click', () => {
        const t = document.querySelector(a.getAttribute('href'));
        if (t) openAncestors(t);
      });
    });
  }
})();
