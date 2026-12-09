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
    " #hero, #about, #services, #pricing, #process, #projects, #testimonials, #contact",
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
   ANIMATION WORK PROCESS
======================================== */

const processSection = document.querySelector(".process-section");

if (processSection) {
  const processIntro = processSection.querySelector(".process-intro");
  const processSteps = gsap.utils.toArray(".process-step");
  const processCenter = processSection.querySelector(".process-center");

  gsap.set([processIntro, processCenter, ...processSteps], {
    opacity: 0,
  });

  gsap
    .timeline({
      scrollTrigger: {
        trigger: processSection,
        start: "top 75%",
        once: true,
      },
      defaults: {
        ease: "power3.out",
      },
    })
    .to(processIntro, {
      opacity: 1,
      x: 0,
      duration: 0.7,
    })
    .to(
      processCenter,
      {
        opacity: 1,
        scale: 1,
        duration: 0.6,
      },
      "-=0.3",
    )
    .to(
      processSteps,
      {
        opacity: 1,
        y: 0,
        duration: 0.55,
        stagger: 0.12,
      },
      "-=0.2",
    );
}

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
  testimonialIndex = (testimonialIndex + 1) % testimonialCards.length;

  updateTestimonials();
}

function prevTestimonial() {
  testimonialIndex =
    (testimonialIndex - 1 + testimonialCards.length) % testimonialCards.length;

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
    email: "TON_EMAIL@example.com",
    whatsapp: "229XXXXXXXX", // Indicatif pays + numéro, sans + ni espaces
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

  previous?.addEventListener("click", () => showProject(activeIndex - 1));
  next?.addEventListener("click", () => showProject(activeIndex + 1));
  dots.forEach((dot, i) => dot.addEventListener("click", () => showProject(i)));
  showProject(0);
});
