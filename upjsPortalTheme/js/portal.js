/**
 * Portál vedeckých časopisov UPJŠ – small progressive enhancements.
 * Everything works without JavaScript.
 */
(function () {
	'use strict';

	/* Mobile menu: keep aria-expanded in sync (the Default theme JS toggles the classes); Esc closes it. */
	var toggle = document.querySelector('.up-menu-toggle');
	var menu = document.getElementById('upSiteNav');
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

	/* Letter bar: move keyboard focus to the letter group that was jumped to. */
	document.addEventListener('click', function (e) {
		var link = e.target.closest ? e.target.closest('.up-az a[href^="#"]') : null;
		if (!link) {
			return;
		}
		var target = document.getElementById(link.getAttribute('href').slice(1));
		if (target) {
			target.setAttribute('tabindex', '-1');
			window.setTimeout(function () { target.focus({ preventScroll: true }); }, 0);
		}
	});
})();
