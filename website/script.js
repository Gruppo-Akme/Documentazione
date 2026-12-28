const main = document.querySelector("main");
const navNav = document.querySelector("#nav-navigation");

// Rileva se ci troviamo nella pagina principale (index.html) o nel glossario
const isIndexPage = document.querySelector("main section#rtb") !== null;

if (isIndexPage) {
  // =========================================================================
  // MODALITÀ SITO PRINCIPALE: Scorrimento tra le sezioni con animazione lenta
  // =========================================================================
  const navLinks = document.querySelectorAll("#nav-navigation a");
  const sections = document.querySelectorAll("main section");
  const logoLink = document.querySelector("#header-logo a");

  let currentSectionId = "";
  let isNavClicking = false;
  let navClickTimeout = null;

  const isMainScrollable = () =>
    main && main.scrollHeight > main.clientHeight && window.getComputedStyle(main).overflowY !== "visible";

  const getSectionTop = (sec) =>
    isMainScrollable()
      ? sec.offsetTop
      : (sec.getBoundingClientRect().top + (window.scrollY || document.documentElement.scrollTop));

  const scrollToPosition = (top) => {
    const scroller = isMainScrollable() ? main : window;
    scroller.scrollTo({ top, behavior: "smooth" });
  };

  const setActiveNav = (id) => {
    navLinks.forEach(link => {
      const linkId = link.getAttribute("href")?.replace("#", "");
      if (linkId === id) {
        link.classList.add("active");
        if (navNav && navNav.scrollHeight > navNav.clientHeight) {
          link.scrollIntoView({ block: "nearest", inline: "nearest" });
        }
      } else {
        link.classList.remove("active");
      }
    });
  };

  const navigateToSection = (targetSec, pushHistory = true) => {
    if (!targetSec) return;
    const targetId = targetSec.id;

    isNavClicking = true;
    clearTimeout(navClickTimeout);
    navClickTimeout = setTimeout(() => {
      isNavClicking = false;
    }, 900);

    sections.forEach(s => {
      if (s !== targetSec) s.classList.remove("is-active-section");
    });
    targetSec.classList.remove("is-active-section");
    void targetSec.offsetWidth;
    targetSec.classList.add("is-active-section");

    currentSectionId = targetId;
    setActiveNav(targetId);
    scrollToPosition(getSectionTop(targetSec));
    if (pushHistory) {
      history.pushState(null, "", `#${targetId}`);
    }
  };

  // Rileva la sezione attualmente visibile durante lo scorrimento
  const observerOptions = {
    root: null,
    threshold: [0.2, 0.55]
  };

  const sectionObserver = new IntersectionObserver((entries) => {
    if (isNavClicking) return;

    entries.forEach(entry => {
      const sec = entry.target;
      if (entry.isIntersecting) {
        // Avvia l'animazione di comparsa ogni volta che la sezione entra nella vista
        if (!sec.classList.contains("is-active-section")) {
          sec.classList.add("is-active-section");
        }
      } else {
        // Quando esce dalla vista, resetta la classe per permettere la ripartenza alla prossima entrata
        sec.classList.remove("is-active-section");
      }
    });

    // Seleziona la sezione con maggiore visibilità per aggiornare il link attivo nella navbar
    const containerTop = isMainScrollable() ? main.getBoundingClientRect().top : 0;
    const containerBottom = isMainScrollable() ? main.getBoundingClientRect().bottom : window.innerHeight;
    let mostVisibleSec = null;
    let maxVisibleHeight = 0;
    sections.forEach(s => {
      const rect = s.getBoundingClientRect();
      const visibleHeight = Math.max(0, Math.min(rect.bottom, containerBottom) - Math.max(rect.top, containerTop));
      if (visibleHeight > maxVisibleHeight) {
        maxVisibleHeight = visibleHeight;
        mostVisibleSec = s;
      }
    });

    if (mostVisibleSec && mostVisibleSec.id !== currentSectionId && maxVisibleHeight > 100) {
      currentSectionId = mostVisibleSec.id;
      setActiveNav(mostVisibleSec.id);
      history.replaceState(null, "", `#${mostVisibleSec.id}`);
    }
  }, observerOptions);

  sections.forEach(sec => sectionObserver.observe(sec));

  // Gestione click sui link di navigazione della sidebar
  navLinks.forEach(link => {
    link.addEventListener("click", (e) => {
      const targetId = link.getAttribute("href")?.replace("#", "");
      const targetSec = document.getElementById(targetId);
      if (targetSec) {
        e.preventDefault();
        navigateToSection(targetSec, true);
      }
    });
  });

  // Gestione click sul logo Akme Group
  if (logoLink) {
    logoLink.addEventListener("click", (e) => {
      const targetId = logoLink.getAttribute("href")?.replace("#", "");
      const targetSec = document.getElementById(targetId);
      if (targetSec) {
        e.preventDefault();
        navigateToSection(targetSec, true);
      }
    });
  }

  // Gestione dell'hash iniziale e navigazione cronologia browser
  const initHash = () => {
    const hash = window.location.hash?.replace("#", "");
    const sec = document.getElementById(hash) || sections[0];
    if (sec) {
      currentSectionId = sec.id;
      sec.classList.add("is-active-section");
      setActiveNav(sec.id);
      scrollToPosition(getSectionTop(sec));
    }
  };

  // Mostra il numero totale di documenti e limita la vista agli ultimi 3 elementi con tendina "Visualizza tutto"
  const initCollapsibleLists = () => {
    const MAX_VISIBLE = 3;
    const headings = document.querySelectorAll("#rtb h3, #diapositive h3");

    headings.forEach(h3 => {
      const items = [];
      let sibling = h3.nextElementSibling;
      while (sibling && sibling.tagName === "H4") {
        items.push(sibling);
        sibling = sibling.nextElementSibling;
      }

      const countSpan = document.createElement("span");
      countSpan.className = "section-doc-count";
      countSpan.textContent = ` (${items.length})`;
      h3.appendChild(countSpan);

      if (h3.closest("#diapositive") || items.length <= MAX_VISIBLE) return;

      const extraItems = items.slice(MAX_VISIBLE);
      extraItems.forEach(item => item.classList.add("is-collapsed-item"));

      const toggleBtn = document.createElement("button");
      toggleBtn.type = "button";
      toggleBtn.className = "toggle-all-btn";
      toggleBtn.setAttribute("aria-expanded", "false");

      const labelSpan = document.createElement("span");
      labelSpan.className = "toggle-all-label";
      labelSpan.textContent = "Visualizza tutto";

      const chevron = document.createElement("span");
      chevron.className = "toggle-all-chevron";
      chevron.setAttribute("aria-hidden", "true");
      chevron.innerHTML = `<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"></polyline></svg>`;

      toggleBtn.append(labelSpan, chevron);

      toggleBtn.addEventListener("click", () => {
        const isExpanded = toggleBtn.getAttribute("aria-expanded") === "true";
        if (isExpanded) {
          extraItems.forEach(item => {
            item.classList.add("is-collapsed-item");
            item.classList.remove("is-expanded-item");
          });
          toggleBtn.setAttribute("aria-expanded", "false");
          labelSpan.textContent = "Visualizza tutto";
        } else {
          extraItems.forEach(item => {
            item.classList.remove("is-collapsed-item");
            item.classList.add("revealed", "is-expanded-item");
          });
          toggleBtn.setAttribute("aria-expanded", "true");
          labelSpan.textContent = "Mostra meno";
        }
      });

      items[items.length - 1].insertAdjacentElement("afterend", toggleBtn);
    });
  };

  initCollapsibleLists();

  window.addEventListener("hashchange", () => {
    const hash = window.location.hash?.replace("#", "");
    const sec = document.getElementById(hash);
    if (sec && sec.id !== currentSectionId) {
      navigateToSection(sec, false);
    }
  });

  initHash();

} else {
  // =========================================================================
  // MODALITÀ GLOSSARIO: Scrollspy continuo delle sezioni alfabetiche A-Z
  // =========================================================================
  const navLinks = document.querySelectorAll("#nav-navigation a");
  const sections = document.querySelectorAll("main section");

  if (sections.length > 0 && navLinks.length > 0) {
    const setActiveLink = (id) => {
      navLinks.forEach(link => {
        const isMatch = link.getAttribute("href") === `#${id}`;
        if (isMatch) {
          if (!link.classList.contains("active")) {
            link.classList.add("active");
          }
          if (navNav && navNav.scrollHeight > navNav.clientHeight) {
            link.scrollIntoView({ block: "nearest", inline: "nearest" });
          }
        } else {
          link.classList.remove("active");
        }
      });
    };

    const updateActiveSection = () => {
      if (sections.length === 0) return;

      const isMainScrollable = main && (main.scrollHeight > main.clientHeight) && window.getComputedStyle(main).overflowY !== "visible";
      const scrollTop = isMainScrollable ? main.scrollTop : (window.scrollY || document.documentElement.scrollTop);
      const scrollHeight = isMainScrollable ? main.scrollHeight : document.documentElement.scrollHeight;
      const clientHeight = isMainScrollable ? main.clientHeight : window.innerHeight;

      if (scrollTop <= 10) {
        setActiveLink(sections[0].id);
        return;
      }

      if (scrollTop + clientHeight >= scrollHeight - 10) {
        setActiveLink(sections[sections.length - 1].id);
        return;
      }

      const containerTop = isMainScrollable ? main.getBoundingClientRect().top : 0;
      const offset = 120;
      let currentSectionId = sections[0].id;

      for (let i = 0; i < sections.length; i++) {
        const rect = sections[i].getBoundingClientRect();
        const relativeTop = rect.top - containerTop;

        if (relativeTop <= offset) {
          currentSectionId = sections[i].id;
        } else {
          break;
        }
      }

      setActiveLink(currentSectionId);
    };

    let ticking = false;
    const onScroll = () => {
      if (!ticking) {
        window.requestAnimationFrame(() => {
          updateActiveSection();
          ticking = false;
        });
        ticking = true;
      }
    };

    if (main) {
      main.addEventListener("scroll", onScroll, { passive: true });
    }
    window.addEventListener("scroll", onScroll, { passive: true });

    navLinks.forEach(link => {
      link.addEventListener("click", () => {
        const targetId = link.getAttribute("href")?.replace("#", "");
        if (targetId) {
          setActiveLink(targetId);
        }
      });
    });

    updateActiveSection();
    window.addEventListener("load", updateActiveSection);
  }
}

// =========================================================================
// ANIMAZIONE COMPARSA ALLO SCROLL PER FILE E CONTENUTI
// =========================================================================
const initScrollReveal = () => {
  const itemsToReveal = document.querySelectorAll("main section h4, main section h3, .member-item");
  if (!itemsToReveal.length) return;

  if (window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
    return;
  }

  itemsToReveal.forEach(el => el.classList.add("reveal-item"));

  const revealElement = (el, delay = 0) => {
    if (!el.classList.contains("revealed")) {
      if (delay > 0) {
        setTimeout(() => el.classList.add("revealed"), delay);
      } else {
        el.classList.add("revealed");
      }
    }
  };

  const checkVisibility = () => {
    const unrevealed = document.querySelectorAll(".reveal-item:not(.revealed)");
    if (!unrevealed.length) return;

    const viewportHeight = window.innerHeight;
    unrevealed.forEach((el, index) => {
      const rect = el.getBoundingClientRect();
      if (rect.top < viewportHeight - 20 && rect.bottom > 20) {
        revealElement(el, index * 35);
      }
    });
  };

  checkVisibility();
  if (main) {
    main.addEventListener("scroll", checkVisibility, { passive: true });
  }
  window.addEventListener("scroll", checkVisibility, { passive: true });
  window.addEventListener("load", checkVisibility);
};

if (document.readyState === "loading") {
  document.addEventListener("DOMContentLoaded", initScrollReveal);
} else {
  initScrollReveal();
}
