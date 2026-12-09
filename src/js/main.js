import { gsap } from "gsap";
import { ScrollTrigger } from "gsap/ScrollTrigger";
import "@fortawesome/fontawesome-free/css/all.min.css";
import "../style.css";

gsap.registerPlugin(ScrollTrigger);

// Compatibilité avec le JavaScript original, qui vérifie window.gsap.
window.gsap = gsap;
window.ScrollTrigger = ScrollTrigger;

document.addEventListener("DOMContentLoaded", () => {
  const toggle = document.getElementById("nav-toggle");
  const close = document.getElementById("nav-close");
  const sidebar = document.getElementById("mobile-sidebar");
  const overlay = document.getElementById("nav-overlay");

  if (!toggle || !close || !sidebar || !overlay) return;

  let previousOverflow = "";

  function openMenu() {
    if (sidebar.classList.contains("is-open")) return;
    previousOverflow = document.body.style.overflow;

    sidebar.classList.add("is-open");
    overlay.classList.add("is-visible");

    toggle.setAttribute("aria-expanded", "true");
    sidebar.setAttribute("aria-hidden", "false");

    document.body.style.overflow = "hidden";
    close.focus();
  }

  function closeMenu() {
    if (!sidebar.classList.contains("is-open")) return;
    sidebar.classList.remove("is-open");
    overlay.classList.remove("is-visible");

    toggle.setAttribute("aria-expanded", "false");
    sidebar.setAttribute("aria-hidden", "true");

    document.body.style.overflow = previousOverflow;
    toggle.focus();
  }

  toggle.addEventListener("click", openMenu);
  close.addEventListener("click", closeMenu);
  overlay.addEventListener("click", closeMenu);

  // Fermer après avoir choisi une rubrique
  sidebar.querySelectorAll("a").forEach((link) => {
    link.addEventListener("click", () => {
      sidebar.classList.remove("is-open");
      overlay.classList.remove("is-visible");

      toggle.setAttribute("aria-expanded", "false");
      sidebar.setAttribute("aria-hidden", "true");

      document.body.style.overflow = previousOverflow;
    });
  });

  // Fermer avec Escape
  document.addEventListener("keydown", (event) => {
    if (event.key === "Escape" && sidebar.classList.contains("is-open")) {
      closeMenu();
    }
  });

  // Fermer si on repasse en version desktop
  window.addEventListener("resize", () => {
    if (window.innerWidth > 900 && sidebar.classList.contains("is-open")) {
      closeMenu();
    }
  });

  // Synchroniser l'icône active avec la section visible
  const sections = document.querySelectorAll(
    "#hero, #about, #services, #pricing, #process, #projects, #testimonials, #contact",
  );

  const navLinks = document.querySelectorAll(
    ".desktop-nav__link, .mobile-nav-link",
  );

  const observer = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (!entry.isIntersecting) return;

        const currentId = `#${entry.target.id}`;

        navLinks.forEach((link) => {
          const isActive = link.getAttribute("href") === currentId;

          link.classList.toggle("is-active", isActive);

          if (isActive) {
            link.setAttribute("aria-current", "location");
          } else {
            link.removeAttribute("aria-current");
          }
        });
      });
    },
    {
      threshold: 0.35,
    },
  );

  sections.forEach((section) => observer.observe(section));
});

/* ========================================
   PROCESS — REVEAL ANIMATIONS
======================================== */
const processSection = document.querySelector(".process-section");
if (processSection && !window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
  const processHeading = processSection.querySelector(".process-heading");
  const processRows = processSection.querySelectorAll(".process-row");
  gsap.fromTo(processHeading,{opacity:0,y:24},{opacity:1,y:0,duration:.65,ease:"power3.out",scrollTrigger:{trigger:processSection,start:"top 75%",once:true}});
  gsap.fromTo(processRows,{opacity:0,y:18},{opacity:1,y:0,duration:.55,stagger:.12,ease:"power2.out",scrollTrigger:{trigger:processSection,start:"top 68%",once:true}});
}

/* ========================================
   TESTIMONIALS CAROUSEL
======================================== */
/* ========================================
   TESTIMONIALS CAROUSEL
======================================== */

/* ==========================================
   TESTIMONIALS CAROUSEL
========================================== */

const testimonialCards = document.querySelectorAll(".testimonial-card");
const testimonialDots = document.querySelectorAll(".testimonial-dot");

const testimonialPrev = document.getElementById("testimonial-prev");
const testimonialNext = document.getElementById("testimonial-next");

let testimonialIndex = 0;

function updateTestimonials() {
  const total = testimonialCards.length;

  testimonialCards.forEach((card, index) => {
    card.classList.remove("is-active", "is-prev", "is-next");

    if (index === testimonialIndex) {
      card.classList.add("is-active");
    } else if (index === (testimonialIndex - 1 + total) % total) {
      card.classList.add("is-prev");
    } else if (index === (testimonialIndex + 1) % total) {
      card.classList.add("is-next");
    }
  });

  testimonialDots.forEach((dot, index) => {
    dot.classList.toggle("is-active", index === testimonialIndex);
  });
}

function nextTestimonial() {
  if (!testimonialCards.length) return;
  testimonialIndex = (testimonialIndex + 1) % testimonialCards.length;
  updateTestimonials();
}

function prevTestimonial() {
  if (!testimonialCards.length) return;
  testimonialIndex = (testimonialIndex - 1 + testimonialCards.length) % testimonialCards.length;
  updateTestimonials();
}

testimonialNext?.addEventListener("click", nextTestimonial);
testimonialPrev?.addEventListener("click", prevTestimonial);

testimonialDots.forEach((dot, index) => {
  dot.addEventListener("click", () => {
    testimonialIndex = index;
    updateTestimonials();
  });
});

updateTestimonials();

/* Défilement automatique, avec pause au survol et au clavier. */
function enableCarouselAutoplay(container, advance, delay = 5000) {
  if (!container || window.matchMedia("(prefers-reduced-motion: reduce)").matches) return;

  let autoplayId;
  const stop = () => {
    window.clearInterval(autoplayId);
    autoplayId = undefined;
  };
  const start = () => {
    stop();
    if (!document.hidden && !container.matches(":hover") && !container.contains(document.activeElement)) {
      autoplayId = window.setInterval(advance, delay);
    }
  };

  container.addEventListener("mouseenter", stop);
  container.addEventListener("mouseleave", start);
  container.addEventListener("focusin", stop);
  container.addEventListener("focusout", (event) => {
    if (!container.contains(event.relatedTarget)) start();
  });
  container.addEventListener("pointerdown", stop);
  window.addEventListener("pointerup", () => {
    if (!container.matches(":hover") && !container.contains(document.activeElement)) start();
  });
  window.addEventListener("pointercancel", start);
  document.addEventListener("visibilitychange", () => {
    if (document.hidden) stop();
    else start();
  });

  start();
}

function enableGrabNavigation(container, onNext, onPrevious) {
  if (!container) return;

  let startX = 0;
  let startY = 0;
  let isDragging = false;
  let activePointerId = null;

  container.addEventListener("pointerdown", (event) => {
    if (event.target.closest("button, a, input, select, textarea")) return;
    if (event.pointerType === "mouse" && event.button !== 0) return;

    startX = event.clientX;
    startY = event.clientY;
    activePointerId = event.pointerId;
    isDragging = true;
    container.classList.add("is-grabbing");
  });

  const resetDrag = () => {
    isDragging = false;
    activePointerId = null;
    container.classList.remove("is-grabbing");
  };

  const finishDrag = (event) => {
    if (!isDragging || event.pointerId !== activePointerId) return;

    const deltaX = event.clientX - startX;
    const deltaY = event.clientY - startY;
    resetDrag();

    // Ne change de carte que si le geste est clairement horizontal.
    if (Math.abs(deltaX) < 45 || Math.abs(deltaX) < Math.abs(deltaY) * 1.2) return;
    if (deltaX < 0) onNext();
    else onPrevious();
  };

  container.addEventListener("pointerup", finishDrag);
  window.addEventListener("pointerup", finishDrag);
  window.addEventListener("pointercancel", resetDrag);
}

const testimonialStage = document.getElementById("testimonial-stage");
enableGrabNavigation(testimonialStage, nextTestimonial, prevTestimonial);
enableCarouselAutoplay(testimonialStage, nextTestimonial, 5500);

/* ========================================
   PROJECTS — GSAP ANIMATIONS
======================================== */

document.addEventListener("DOMContentLoaded", () => {
  const projectsSection = document.querySelector(".projects-section");

  if (!projectsSection) return;

  const projectElements = projectsSection.querySelectorAll(".project-reveal");

  const reduceMotion = window.matchMedia(
    "(prefers-reduced-motion: reduce)",
  ).matches;

  if (reduceMotion || !window.gsap || !window.ScrollTrigger) {
    return;
  }

  gsap.registerPlugin(ScrollTrigger);

  // Animation de l'en-tête
  gsap.fromTo(
    ".projects-header",
    {
      opacity: 0,
      y: 35,
    },
    {
      opacity: 1,
      y: 0,
      duration: 0.8,
      ease: "power3.out",
      scrollTrigger: {
        trigger: projectsSection,
        start: "top 78%",
        once: true,
      },
    },
  );

  // Animation des cartes
  gsap.fromTo(
    projectElements,
    {
      opacity: 0,
      y: 45,
    },
    {
      opacity: 1,
      y: 0,
      duration: 0.75,
      stagger: 0.18,
      ease: "power3.out",
      scrollTrigger: {
        trigger: projectsSection,
        start: "top 68%",
        once: true,
      },
    },
  );

  // Animation du bas de section
  gsap.fromTo(
    ".projects-bottom",
    {
      opacity: 0,
      y: 20,
    },
    {
      opacity: 1,
      y: 0,
      duration: 0.6,
      ease: "power2.out",
      scrollTrigger: {
        trigger: ".projects-bottom",
        start: "top 95%",
        once: true,
      },
    },
  );

  /* ==========================================
   CONTACT FORM - WHATSAPP
========================================== */

  // CONFIGURATION : remplace ces deux valeurs
  const CONTACT_CONFIG = {
    email: "vzoungla@gmail.com",
    whatsapp: "2290148629944", // Indicatif pays + numéro, sans + ni espaces
  };

  // Afficher les coordonnées dans la section
  const emailLink = document.getElementById("contact-email-link");
  const emailText = document.getElementById("contact-email-text");
  const whatsappLink = document.getElementById("contact-whatsapp-link");
  const phoneText = document.getElementById("contact-phone-text");

  if (emailLink && emailText) {
    emailLink.href = `mailto:${CONTACT_CONFIG.email}`;
    emailText.textContent = CONTACT_CONFIG.email;
  }

  if (whatsappLink && phoneText) {
    whatsappLink.href = `https://wa.me/${CONTACT_CONFIG.whatsapp}`;
    phoneText.textContent = "Discutons directement sur WhatsApp";
  }

  // TRAITEMENT DU FORMULAIRE
  const contactForm = document.getElementById("contact-form");
  const contactError = document.getElementById("contact-error");

  if (contactForm) {
    contactForm.addEventListener("submit", (event) => {
      event.preventDefault();

      // Récupération des champs
      const nameField = document.getElementById("contact-name");
      const emailField = document.getElementById("contact-email");
      const serviceField = document.getElementById("contact-service");
      const messageField = document.getElementById("contact-message");
      if (!nameField || !emailField || !serviceField || !messageField) return;

      const name = nameField.value.trim();
      const email = emailField.value.trim();
      const service = serviceField.value;
      const message = messageField.value.trim();

      if (contactError) {
        contactError.classList.add("hidden");
        contactError.textContent = "";
      }

      // Vérification
      if (!name || !email || !service || !message) {
        if (contactError) {
          contactError.textContent = "Veuillez remplir tous les champs.";
          contactError.classList.remove("hidden");
        }
        return;
      }

      // Vérification du numéro WhatsApp configuré
      if (!/^\d{8,15}$/.test(CONTACT_CONFIG.whatsapp)) {
        if (contactError) {
          contactError.textContent =
            "Le numéro WhatsApp du développeur doit être configuré dans le JavaScript.";
          contactError.classList.remove("hidden");
        }
        return;
      }

      // Construction du message
      const whatsappMessage = `
Bonjour Julio !

Je souhaite discuter d'un projet avec vous.

👤 Nom : ${name}
📧 E-mail : ${email}
💼 Type de projet : ${service}

📝 Présentation de mon projet :
${message}

Je reste disponible pour échanger avec vous.
    `.trim();

      // Encodage du message
      const encodedMessage = encodeURIComponent(whatsappMessage);

      // Création du lien WhatsApp
      const whatsappURL = `https://wa.me/${CONTACT_CONFIG.whatsapp}?text=${encodedMessage}`;

      // Ouverture de WhatsApp
      window.open(whatsappURL, "_blank", "noopener,noreferrer");
    });
  }
});


/* =========================================================
   PROJECTS — accessible three-slide carousel
========================================================= */
document.addEventListener("DOMContentLoaded", () => {
  const slides = [...document.querySelectorAll("[data-project-slide]")];
  const dots = [...document.querySelectorAll("[data-project-dot]")];
  const previous = document.getElementById("project-prev");
  const next = document.getElementById("project-next");
  if (!slides.length || !dots.length) return;

  let activeIndex = 0;
  const showProject = (index) => {
    activeIndex = (index + slides.length) % slides.length;
    slides.forEach((slide, i) => {
      const active = i === activeIndex;
      slide.classList.toggle("is-active", active);
      slide.setAttribute("aria-hidden", String(!active));
    });
    dots.forEach((dot, i) => {
      const active = i === activeIndex;
      dot.classList.toggle("is-active", active);
      if (active) dot.setAttribute("aria-current", "true");
      else dot.removeAttribute("aria-current");
    });
  };

  const showNextProject = () => showProject(activeIndex + 1);
  const showPreviousProject = () => showProject(activeIndex - 1);

  previous?.addEventListener("click", showPreviousProject);
  next?.addEventListener("click", showNextProject);
  dots.forEach((dot, i) => dot.addEventListener("click", () => showProject(i)));

  const projectCarousel = document.querySelector(".project-carousel");
  enableGrabNavigation(projectCarousel, showNextProject, showPreviousProject);
  enableCarouselAutoplay(projectCarousel, showNextProject, 6000);

  showProject(0);
});


/* ========================================
   BACK TO TOP BUTTON
======================================== */
document.addEventListener("DOMContentLoaded", () => {
  const backToTop = document.createElement("button");
  backToTop.type = "button";
  backToTop.className = "back-to-top";
  backToTop.setAttribute("aria-label", "Retourner en haut de la page");
  backToTop.setAttribute("title", "Retour en haut");
  backToTop.innerHTML = '<i class="fa-solid fa-arrow-up" aria-hidden="true"></i>';
  document.body.appendChild(backToTop);

  const toggleBackToTop = () => {
    backToTop.classList.toggle("is-visible", window.scrollY > 350);
  };

  window.addEventListener("scroll", toggleBackToTop, { passive: true });
  toggleBackToTop();

  backToTop.addEventListener("click", () => {
    const reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    window.scrollTo({
      top: 0,
      behavior: reduceMotion ? "auto" : "smooth",
    });
  });
});



/* =========================================================
   PORTFOLIO — GLOBAL GSAP REVEALS
   Animations adaptées aux classes réelles du portfolio.
========================================================= */
(() => {
  const reduceMotion = window.matchMedia(
    "(prefers-reduced-motion: reduce)",
  ).matches;

  if (reduceMotion) {
    // Le contenu reste immédiatement visible si l'utilisateur
    // préfère limiter les animations.
    gsap.set(
      [
        ".hero__intro > *",
        ".hero__identity",
        ".hero__description",
        ".hero__actions",
        ".expertise-copy > *",
        ".expertise-panel",
        ".services-heading",
        ".services-side > *",
        ".service-tile",
        ".pricing-header > *",
        ".pricing-card",
        ".testimonials-heading > *",
        "#testimonials .testimonial-stage",
        "#contact > div > *",
        ".footer-container > *",
      ],
      { clearProps: "all" },
    );
    return;
  }

  // Fonction commune : apparition au moment où la section entre
  // dans la zone visible de l'écran.
  const revealOnScroll = (targets, trigger, options = {}) => {
    const elements = gsap.utils.toArray(targets).filter(Boolean);
    if (!elements.length) return;

    gsap.fromTo(
      elements,
      {
        autoAlpha: 0,
        y: options.fromY ?? 34,
      },
      {
        autoAlpha: 1,
        y: 0,
        duration: options.duration ?? 0.75,
        delay: options.delay ?? 0,
        stagger: options.stagger ?? 0,
        ease: options.ease ?? "power3.out",
        clearProps: "transform",
        scrollTrigger: {
          trigger: trigger || elements[0],
          start: options.start ?? "top 82%",
          once: true,
        },
      },
    );
  };

  /* HERO — entrée progressive au chargement */
  const hero = document.querySelector("#hero");
  if (hero) {
    const heroTimeline = gsap.timeline({
      defaults: { ease: "power3.out" },
      delay: 0.12,
    });

    heroTimeline
      .fromTo(
        ".hero__badge",
        { autoAlpha: 0, y: 22, scale: 0.92 },
        { autoAlpha: 1, y: 0, scale: 1, duration: 0.65 },
      )
      .fromTo(
        ".hero__title",
        { autoAlpha: 0, y: 38 },
        { autoAlpha: 1, y: 0, duration: 0.85 },
        "-=0.28",
      )
      .fromTo(
        ".hero__description",
        { autoAlpha: 0, y: 24 },
        { autoAlpha: 1, y: 0, duration: 0.7 },
        "-=0.42",
      )
      .fromTo(
        ".hero__actions",
        { autoAlpha: 0, y: 20 },
        { autoAlpha: 1, y: 0, duration: 0.65 },
        "-=0.35",
      );

    // Portrait : mouvement léger, sans zoom permanent.
    const portrait = hero.querySelector(".hero__portrait");
    if (portrait) {
      gsap.fromTo(
        portrait,
        { autoAlpha: 0, x: 38, scale: 0.96 },
        {
          autoAlpha: 1,
          x: 0,
          scale: 1,
          duration: 1.15,
          delay: 0.35,
          ease: "power2.out",
        },
      );
    }

    // Navigation : apparition discrète uniquement au chargement.
    gsap.fromTo(
      ".site-header__inner > *",
      { autoAlpha: 0, y: -14 },
      {
        autoAlpha: 1,
        y: 0,
        duration: 0.55,
        stagger: 0.08,
        delay: 0.15,
        ease: "power2.out",
      },
    );
  }

  /* ABOUT / EXPERTISE */
  const about = document.querySelector("#about");
  if (about) {
    revealOnScroll(
      ".expertise-copy > *",
      about,
      { stagger: 0.12, fromY: 28, start: "top 78%" },
    );
    revealOnScroll(
      ".expertise-panel",
      about,
      { delay: 0.12, fromY: 42, duration: 0.85, start: "top 76%" },
    );
    revealOnScroll(
      ".expertise-tech",
      ".expertise-panel",
      { stagger: 0.07, fromY: 18, start: "top 78%" },
    );
  }

  /* SERVICES */
  const services = document.querySelector("#services");
  if (services) {
    revealOnScroll(".services-heading", services, { fromY: 24 });
    revealOnScroll(
      ".services-side > *",
      ".services-content",
      { stagger: 0.12, fromY: 25, start: "top 78%" },
    );
    revealOnScroll(
      ".service-tile",
      ".services-board",
      { stagger: 0.13, fromY: 30, start: "top 80%" },
    );
  }

  /* OFFRES & TARIFS */
  const pricing = document.querySelector("#pricing");
  if (pricing) {
    revealOnScroll(
      ".pricing-header > *",
      pricing,
      { stagger: 0.1, fromY: 24 },
    );
    revealOnScroll(
      ".pricing-card",
      ".pricing-grid",
      { stagger: 0.16, fromY: 42, duration: 0.8, start: "top 80%" },
    );
  }

  /* PROCESSUS : l'animation de la timeline existante est conservée. */

  /* PROJETS : l'animation GSAP et le carrousel existants sont conservés. */

  /* TÉMOIGNAGES — animer le bloc complet pour ne pas perturber
     les transformations et opacités gérées par le carrousel. */
  const testimonials = document.querySelector("#testimonials");
  if (testimonials) {
    revealOnScroll(
      ".testimonials-heading > *",
      testimonials,
      { stagger: 0.1, fromY: 24 },
    );
    revealOnScroll(
      ".testimonial-stage",
      testimonials,
      { delay: 0.12, fromY: 28, duration: 0.8, start: "top 78%" },
    );
    revealOnScroll(
      ".testimonial-controls",
      testimonials,
      { delay: 0.22, fromY: 16, duration: 0.6, start: "top 78%" },
    );
  }

  /* CONTACT */
  const contact = document.querySelector("#contact");
  if (contact) {
    revealOnScroll(
      "#contact > div > *",
      contact,
      { stagger: 0.16, fromY: 36, duration: 0.85, start: "top 78%" },
    );
    revealOnScroll(
      "#contact form > *",
      "#contact form",
      { stagger: 0.07, fromY: 18, duration: 0.6, start: "top 82%" },
    );
  }

  /* FOOTER */
  const footer = document.querySelector(".portfolio-footer");
  if (footer) {
    revealOnScroll(
      ".footer-container > *",
      footer,
      { stagger: 0.1, fromY: 22, duration: 0.65, start: "top 90%" },
    );
    revealOnScroll(
      ".footer-bottom",
      footer,
      { delay: 0.15, fromY: 14, duration: 0.55, start: "top 95%" },
    );
  }

  // Recalcule les positions après l'initialisation des animations.
  requestAnimationFrame(() => ScrollTrigger.refresh());
})();
