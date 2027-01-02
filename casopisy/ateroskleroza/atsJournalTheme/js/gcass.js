/**
 * Geographia Cassoviensis theme – small progressive enhancements.
 * Everything works without JavaScript; this only improves the experience.
 */
(function () {
	'use strict';

	/* Mobile menu: keep aria-expanded in sync (Default theme JS toggles the classes). */
	var toggle = document.querySelector('.gc-menu-toggle');
	var menu = document.getElementById('gcSiteNav');
	if (toggle && menu) {
		toggle.addEventListener('click', function () {
			window.setTimeout(function () {
				toggle.setAttribute('aria-expanded', menu.classList.contains('pkp_site_nav_menu--isOpen') ? 'true' : 'false');
			}, 0);
		});
		document.addEventListener('keydown', function (e) {
			if (e.key === 'Escape' && menu.classList.contains('pkp_site_nav_menu--isOpen')) {
				toggle.click();
				toggle.focus();
			}
		});
	}

	/* Archive year filter: apply on change without reloading; URL keeps ?year= for sharing. */
	var form = document.querySelector('[data-gc-year-filter]');
	if (form) {
		var select = form.querySelector('select');
		var submit = form.querySelector('button[type="submit"]');
		var groups = document.querySelectorAll('[data-gc-year]');
		var status = document.querySelector('[data-gc-year-status]');
		if (submit) {
			submit.hidden = true;
		}
		var apply = function () {
			var year = select.value;
			var shown = 0;
			Array.prototype.forEach.call(groups, function (g) {
				var match = !year || g.getAttribute('data-gc-year') === year;
				g.hidden = !match;
				// collapsible years: the chosen year opens; "all years" restores the default (newest three open)
				if ('open' in g) {
					g.open = year ? match : g.getAttribute('data-gc-default-open') === '1';
				}
				if (match) {
					shown += g.querySelectorAll('.gc-issue-card').length;
				}
			});
			if (status) {
				status.textContent = (status.getAttribute('data-gc-msg') || '%d').replace('%d', String(shown));
			}
			try {
				var url = new URL(window.location.href);
				if (year) {
					url.searchParams.set('year', year);
				} else {
					url.searchParams.delete('year');
				}
				window.history.replaceState(null, '', url.toString());
			} catch (e) { /* ignore */ }
		};
		select.addEventListener('change', apply);
		form.addEventListener('submit', function (e) {
			e.preventDefault();
			apply();
		});
	}

	/* Archive: "Expand all years" / "Collapse older years" (shown only with JavaScript). */
	var expand = document.querySelector('[data-gc-archive-expand]');
	if (expand) {
		var btn = expand.querySelector('button');
		var years = document.querySelectorAll('details[data-gc-year]');
		var allOpen = function () {
			return Array.prototype.every.call(years, function (d) { return d.hidden || d.open; });
		};
		var sync = function () {
			var open = allOpen();
			btn.textContent = btn.getAttribute(open ? 'data-label-collapse' : 'data-label-expand');
			btn.setAttribute('aria-expanded', open ? 'true' : 'false');
		};
		expand.hidden = false;
		btn.addEventListener('click', function () {
			var open = !allOpen();
			Array.prototype.forEach.call(years, function (d) {
				if (!d.hidden) {
					d.open = open ? true : d.getAttribute('data-gc-default-open') === '1';
				}
			});
			sync();
		});
		Array.prototype.forEach.call(years, function (d) { d.addEventListener('toggle', sync); });
		sync();
	}
})();

/* SIC: sections I., II. … of the Terms of publication – the first one is open, the others open on click.
   Without JavaScript the whole text is shown. */
(function () {
	'use strict';
	var box = document.querySelector('[data-ats-terms]');
	if (!box) { return; }
	var heads = Array.prototype.slice.call(box.children).filter(function (n) { return n.tagName === 'H2'; });
	heads.forEach(function (h, i) {
		var d = document.createElement('details');
		var s = document.createElement('summary');
		d.className = 'ats-terms__part';
		d.open = i === 0;
		box.insertBefore(d, h);
		var next = h.nextSibling;
		s.appendChild(h);
		d.appendChild(s);
		while (next && next.tagName !== 'H2') { var n = next.nextSibling; d.appendChild(next); next = n; }
	});
	/* printing shows everything */
	window.addEventListener('beforeprint', function () { box.querySelectorAll('details').forEach(function (d) { d.open = true; }); });
})();
