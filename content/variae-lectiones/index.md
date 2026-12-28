---
title: Variae lectiones
---

Разные версии, переводы и редакции одного и того же места, положенные рядом. Фиксируется сама точка расхождения, без выбора основного чтения.

<div class="scholia-filters" data-target="vl-stream"></div>

<ul class="scholia-stream" id="vl-stream">
  <li data-lang="RU">28-12-2026 | <strong>RU</strong> | [VARIAE LECTIONES] | <a href="./2026-12-28-avtonomiya">Стратегическая автономия / strategic autonomy</a></li>
</ul>

<script>
(function () {
  const langs = ["All", "RU", "EN", "FR", "ES"];
  document.querySelectorAll(".scholia-filters").forEach(function (bar) {
    const list = document.getElementById(bar.dataset.target);
    if (!list || bar.dataset.ready) return;
    bar.dataset.ready = "1";
    const items = Array.from(list.querySelectorAll("li[data-lang]"));
    const render = function (active) {
      items.forEach(function (el) {
        el.style.display = (active === "All" || el.dataset.lang === active) ? "" : "none";
      });
      bar.querySelectorAll("button").forEach(function (btn) {
        btn.style.fontWeight = btn.dataset.lang === active ? "700" : "400";
        btn.style.textDecoration = btn.dataset.lang === active ? "underline" : "none";
      });
    };
    langs.forEach(function (lang) {
      const count = lang === "All" ? items.length : items.filter(function (el) { return el.dataset.lang === lang; }).length;
      const btn = document.createElement("button");
      btn.type = "button";
      btn.dataset.lang = lang;
      btn.textContent = lang + " (" + count + ")";
      btn.style.cssText = "background:none;border:none;padding:0 0.75rem 0 0;cursor:pointer;font:inherit;color:inherit;";
      btn.addEventListener("click", function () { render(lang); });
      bar.appendChild(btn);
    });
    render("All");
  });
})();
</script>
