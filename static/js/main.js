// NexTech — main.js
// =========================================

/**
 * Ajouter un produit au panier (quantité 1)
 */
async function ajouterPanier(produitId, nomProduit) {
    try {
        const res = await fetch('/panier/ajouter', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ produit_id: produitId, quantite: 1 })
        });

        const data = await res.json();

        if (data.success) {
            updateCartCount(data.nb_articles);
            showToast(data.message, true);
        } else if (data.redirect) {
            window.location.href = data.redirect;
        } else {
            showToast(data.message || 'Erreur lors de l\'ajout', false);
        }
    } catch (err) {
        showToast('Erreur de connexion', false);
        console.error('ajouterPanier error:', err);
    }
}

/**
 * Mettre à jour le compteur du panier dans le header
 */
function updateCartCount(count) {
    const el = document.getElementById('cart-count');
    if (!el) return;
    el.textContent = count;
    el.classList.toggle('hidden', count === 0);
    // Animation subtile
    el.style.transform = 'scale(1.4)';
    setTimeout(() => { el.style.transform = 'scale(1)'; el.style.transition = 'transform .2s'; }, 150);
}

/**
 * Afficher un toast de notification
 */
function showToast(message, success = true) {
    const toast = document.getElementById('toast');
    const msgEl = document.getElementById('toast-msg');
    const iconEl = toast?.querySelector('svg path');

    if (!toast || !msgEl) return;

    msgEl.textContent = message;

    if (iconEl) {
        iconEl.setAttribute('d', success
            ? 'M5 13l4 4L19 7'
            : 'M6 18L18 6M6 6l12 12'
        );
        const svgEl = toast.querySelector('svg');
        if (svgEl) svgEl.className = `w-5 h-5 flex-shrink-0 ${success ? 'text-green-400' : 'text-red-400'}`;
    }

    toast.classList.add('show');
    clearTimeout(window._toastTimeout);
    window._toastTimeout = setTimeout(() => toast.classList.remove('show'), 3500);
}

/**
 * Barre de recherche — résultats live
 */
let _searchDebounce;
async function liveSearch(query) {
    clearTimeout(_searchDebounce);
    const container = document.getElementById('search-results');
    if (!container) return;

    if (query.length < 2) {
        container.classList.add('hidden');
        container.innerHTML = '';
        return;
    }

    _searchDebounce = setTimeout(async () => {
        try {
            const res = await fetch(`/api/produits/search?q=${encodeURIComponent(query)}`);
            const results = await res.json();

            if (!results.length) {
                container.classList.add('hidden');
                return;
            }

            container.innerHTML = results.map(p => `
                <a href="/produit/${p.slug}"
                   class="flex items-center gap-3 px-4 py-3 hover:bg-gray-50 transition-colors border-b border-gray-100 last:border-0 group">
                    <div class="w-12 h-12 rounded-xl overflow-hidden bg-gray-100 flex-shrink-0">
                        ${p.image_principale
                            ? `<img src="${p.image_principale}" alt="${escHtml(p.nom)}" class="w-full h-full object-cover group-hover:scale-105 transition-transform">`
                            : '<div class="w-full h-full bg-gray-200"></div>'
                        }
                    </div>
                    <div class="flex-1 min-w-0">
                        <p class="text-sm font-medium text-gray-900 truncate">${escHtml(p.nom)}</p>
                        <p class="text-xs text-gray-400">${escHtml(p.marque_nom || '')}</p>
                    </div>
                    <span class="text-sm font-bold text-brand-900 flex-shrink-0">${parseFloat(p.prix).toFixed(2)}€</span>
                </a>
            `).join('');

            container.classList.remove('hidden');
        } catch (err) {
            console.error('liveSearch error:', err);
        }
    }, 280);
}

/**
 * Toggle la barre de recherche
 */
function toggleSearch() {
    const bar = document.getElementById('search-bar');
    if (!bar) return;
    const wasHidden = bar.classList.contains('hidden');
    bar.classList.toggle('hidden');
    if (wasHidden) {
        const input = document.getElementById('search-input');
        if (input) input.focus();
    }
}

/**
 * Toggle le menu mobile
 */
function toggleMenu() {
    const menu = document.getElementById('mobile-menu');
    if (menu) menu.classList.toggle('hidden');
}

/**
 * Échapper le HTML pour éviter XSS dans les templates JS
 */
function escHtml(str) {
    if (!str) return '';
    return str
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;');
}

/**
 * Fermer la recherche et le menu mobile au clic extérieur
 */
document.addEventListener('click', (e) => {
    const searchBar = document.getElementById('search-bar');
    const searchBtn = e.target.closest('[onclick="toggleSearch()"]');
    const searchResults = document.getElementById('search-results');

    if (searchBar && !searchBar.contains(e.target) && !searchBtn) {
        searchBar.classList.add('hidden');
        if (searchResults) searchResults.classList.add('hidden');
    }

    const mobileMenu = document.getElementById('mobile-menu');
    const burgerBtn = e.target.closest('[onclick="toggleMenu()"]');
    if (mobileMenu && !mobileMenu.contains(e.target) && !burgerBtn) {
        mobileMenu.classList.add('hidden');
    }
});

/**
 * Animation d'entrée pour les cartes produit (Intersection Observer)
 */
document.addEventListener('DOMContentLoaded', () => {
    const cards = document.querySelectorAll('.product-card');
    if (!cards.length) return;

    const observer = new IntersectionObserver((entries) => {
        entries.forEach((entry, i) => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '0';
                entry.target.style.transform = 'translateY(16px)';
                entry.target.style.transition = `opacity .4s ease ${i * 0.06}s, transform .4s ease ${i * 0.06}s`;
                requestAnimationFrame(() => {
                    entry.target.style.opacity = '1';
                    entry.target.style.transform = 'translateY(0)';
                });
                observer.unobserve(entry.target);
            }
        });
    }, { threshold: 0.1 });

    cards.forEach(card => observer.observe(card));
});
