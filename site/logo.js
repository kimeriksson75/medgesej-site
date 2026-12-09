// Ordmärket: medges ej. högst upp, mej. när man har skrollat. Ingen animation (beslut 2026-12-09).
addEventListener('scroll', () => document.body.classList.toggle('scrolled', scrollY > 40), { passive: true });
document.body.classList.toggle('scrolled', scrollY > 40);
