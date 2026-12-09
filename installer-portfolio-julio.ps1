# ============================================================
# Installation du portfolio Julio dans la structure Vite
# À exécuter depuis le dossier racine : portfolio-template
# ============================================================

$ErrorActionPreference = "Stop"

$folders = @(
    "src/js/data",
    "src/js/components",
    "src/js/sections",
    "src/js/utils",
    "public/assets/images",
    "public/assets/projects",
    "public/assets/icons",
    "public/assets/fonts"
)

foreach ($folder in $folders) {
    New-Item -ItemType Directory -Path $folder -Force | Out-Null
}

$html = @'
<!doctype html>
<html lang="fr">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="theme-color" content="#080a08" />
    <title>Julio — Développeur web</title>

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=Poppins:wght@400;500;600;700;800;900&display=swap"
      rel="stylesheet"
    />
  </head>
  <body>
    <main>
      <!-- SECTION 1 : HERO -->
      <section class="page-section hero" id="hero" aria-label="Présentation">
        <img
          class="hero__portrait"
          src="/assets/herome.png"
          alt="Portrait de Julio avec son ordinateur"
          fetchpriority="high"
        />

        <div class="hero__intro">
          <p class="hero__eyebrow hero-animate">Hey 👋 Je suis Julio</p>
          <h1 class="hero__title hero-animate">
            Designer &amp;<br />Developer
          </h1>
          <a href="#about" class="hero__button hero-animate">En savoir plus</a>
        </div>

        <nav class="hero__toolbar hero-animate" aria-label="Navigation rapide">
          <p class="toolbar__label">EXPLORE</p>
          <div class="toolbar__icons">
            <a class="toolbar__item" href="#about" aria-label="À propos">
              <svg
                viewBox="0 0 24 24"
                fill="none"
                stroke="currentColor"
                stroke-width="2"
              >
                <path d="M12 3 3 8l9 5 9-5-9-5Z" />
                <path d="m3 12 9 5 9-5" />
              </svg>
            </a>
            <a class="toolbar__item active" href="#hero" aria-label="Accueil">
              <svg
                viewBox="0 0 24 24"
                fill="none"
                stroke="currentColor"
                stroke-width="2"
              >
                <circle cx="12" cy="12" r="8" />
                <path
                  d="m12 8 1.5 3.5L17 13l-3.5 1.5L12 18l-1.5-3.5L7 13l3.5-1.5L12 8Z"
                />
              </svg>
            </a>
            <a class="toolbar__item" href="#about" aria-label="Parcours">
              <svg
                viewBox="0 0 24 24"
                fill="none"
                stroke="currentColor"
                stroke-width="2"
              >
                <path d="M8 4h9l3 4v12H8z" />
                <path d="M8 8h12M12 4v4" />
              </svg>
            </a>
            <a class="toolbar__item" href="#services" aria-label="Services">
              <svg
                viewBox="0 0 24 24"
                fill="none"
                stroke="currentColor"
                stroke-width="2"
              >
                <path d="M4 7h16v10H4z" />
                <path d="m7 10 2 2-2 2m4 0h4" />
              </svg>
            </a>
            <a class="toolbar__item" href="#contact" aria-label="Contact">
              <svg
                viewBox="0 0 24 24"
                fill="none"
                stroke="currentColor"
                stroke-width="2"
              >
                <rect x="4" y="5" width="16" height="14" rx="2" />
                <path d="m4 8 8 5 8-5" />
              </svg>
            </a>
          </div>
        </nav>

        <p class="hero__description hero-animate">
          Développeur web passionné, je conçois des interfaces modernes et des
          expériences numériques utiles.
        </p>

        <div class="hero__stats">
          <article class="hero-stat hero-animate">
            <h2 class="hero-stat__number">06+</h2>
            <p class="hero-stat__label">Technologies maîtrisées</p>
          </article>
          <article class="hero-stat hero-animate">
            <h2 class="hero-stat__number">100%</h2>
            <p class="hero-stat__label">Passion pour le code</p>
          </article>
          <article class="hero-stat hero-animate">
            <h2 class="hero-stat__number">∞</h2>
            <p class="hero-stat__label">Envie d'apprendre</p>
          </article>
        </div>
      </section>

      <!-- SECTION 2 : ABOUT -->
      <section
        class="page-section about"
        id="about"
        aria-label="À propos de Julio"
      >
        <div class="about__grid" aria-hidden="true">
          <span></span><span></span><span></span> <span></span><span></span
          ><span></span> <span></span><span></span><span></span>
        </div>

        <div class="about__content">
          <div class="about__left">
            <p class="about__eyebrow about-animate">HELLO</p>
            <h2 class="about__title about-animate">I'm Julio</h2>
            <p class="about__description about-animate">
              Passionné par le développement web, je construis des expériences
              numériques modernes, responsives et intuitives. J'aime transformer
              les idées en solutions concrètes grâce au code, à la créativité et
              à l'apprentissage continu.
            </p>

            <div class="about__stats">
              <article class="about-stat about-animate">
                <span class="about-stat__check">
                  <svg
                    viewBox="0 0 24 24"
                    fill="none"
                    stroke="currentColor"
                    stroke-width="3"
                  >
                    <path d="m5 12 5 5L20 7" />
                  </svg>
                </span>
                <h3 class="about-stat__number">06+</h3>
                <p class="about-stat__label">Technologies au quotidien</p>
              </article>
              <article class="about-stat about-animate">
                <span class="about-stat__check">
                  <svg
                    viewBox="0 0 24 24"
                    fill="none"
                    stroke="currentColor"
                    stroke-width="3"
                  >
                    <path d="m5 12 5 5L20 7" />
                  </svg>
                </span>
                <h3 class="about-stat__number">100%</h3>
                <p class="about-stat__label">Passion pour le code</p>
              </article>
              <article class="about-stat about-animate">
                <span class="about-stat__check">
                  <svg
                    viewBox="0 0 24 24"
                    fill="none"
                    stroke="currentColor"
                    stroke-width="3"
                  >
                    <path d="m5 12 5 5L20 7" />
                  </svg>
                </span>
                <h3 class="about-stat__number">∞</h3>
                <p class="about-stat__label">Apprentissage continu</p>
              </article>
            </div>
          </div>

          <div class="about__right">
            <img
              src="./assets/portrait-tech.webp"
              alt="Julio, développeur web"
              class="about__portrait"
              loading="lazy"
            />
            <div
              class="about__decoration about__decoration--top"
              aria-hidden="true"
            >
              <svg viewBox="0 0 45 35">
                <path d="M5 30 17 5" />
                <path d="M23 24 39 12" />
              </svg>
            </div>
            <div
              class="about__decoration about__decoration--bottom"
              aria-hidden="true"
            >
              <svg viewBox="0 0 75 45">
                <path d="M3 28 Q35 32 65 5" />
                <path d="M8 40 Q40 43 72 17" />
              </svg>
            </div>
          </div>
        </div>
      </section>

      <!-- SECTION 3 : SERVICES -->
      <section class="services-section" id="services" aria-label="Mes services">
        <nav class="services-nav" aria-label="Navigation de la section">
          <a class="brand" href="#hero">JULIO<span>.</span></a>
          <div class="nav-center">
            <span class="nav-line"></span><span>MES SERVICES</span>
          </div>
          <a class="contact-link" href="#contact">CONTACT</a>
        </nav>

        <div class="services-intro">
          <div>
            <div class="eyebrow">Ce que je peux faire pour vous</div>
            <h2 class="services-title">MES <span>SERVICES.</span></h2>
          </div>
          <a class="intro-action" href="#contact"
            >Parlons de votre projet <span>↗</span></a
          >
        </div>

        <div class="cards-stage" aria-label="Mes trois services">
          <article class="service-card card-one">
            <img
              src="https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&w=1000&q=85"
              alt="Ordinateur affichant du code dans un espace de travail"
              loading="lazy"
            />
            <div class="card-content">
              <div class="card-top">
                <h3 class="card-title">Création web</h3>
                <span class="card-index">01</span>
              </div>
              <p class="card-description">
                Des sites rapides et optimisés pour le référencement naturel,
                conçus pour présenter votre activité et attirer des visiteurs
                depuis Google.
              </p>
              <ul class="card-services">
                <li>Sites vitrines</li>
                <li>Landing pages</li>
                <li>Portfolios professionnels</li>
                <li>Structure technique SEO</li>
                <li>Balises et contenus optimisés</li>
                <li>Design responsive</li>
              </ul>
            </div>
          </article>

          <article class="service-card card-two">
            <img
              src="https://images.unsplash.com/photo-1558655146-9f40138edfeb?auto=format&fit=crop&w=1000&q=85"
              alt="Espace de travail créatif consacré au design"
              loading="lazy"
            />
            <div class="card-content">
              <div class="card-top">
                <h3 class="card-title">Refonte web</h3>
                <span class="card-index">02</span>
              </div>
              <p class="card-description">
                Je modernise votre site pour améliorer son design, ses
                performances et son référencement sans négliger son
                positionnement existant.
              </p>
              <ul class="card-services">
                <li>Modernisation visuelle</li>
                <li>Amélioration responsive</li>
                <li>Optimisation UI et vitesse</li>
                <li>Amélioration des titres et balises SEO</li>
                <li>Correction des problèmes techniques</li>
              </ul>
            </div>
          </article>

          <article class="service-card card-three">
            <img
              src="https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=1000&q=85"
              alt="Interface de tableau de bord avec graphiques"
              loading="lazy"
            />
            <div class="card-content">
              <div class="card-top">
                <h3 class="card-title">Interfaces interactives</h3>
                <span class="card-index">03</span>
              </div>
              <p class="card-description">
                Des interfaces rapides, accessibles et bien structurées, pensées
                pour offrir une bonne expérience utilisateur et faciliter
                l'indexation de vos contenus.
              </p>
              <ul class="card-services">
                <li>Tableaux de bord</li>
                <li>Formulaires dynamiques</li>
                <li>Catalogues structurés pour le SEO</li>
                <li>Performance et accessibilité</li>
                <li>Composants React</li>
              </ul>
            </div>
          </article>
        </div>

        <div class="services-bottom">
          <span class="scroll-note"
            ><i class="scroll-dot"></i> Faites défiler pour découvrir</span
          >
          <span class="bottom-count">01 — 03 / SERVICES</span>
        </div>
      </section>

      <!-- SECTION 4 : OFFRES & TARIFS -->
      <section
        class="page-section pricing-section"
        id="pricing"
        aria-label="Mes offres et tarifs"
      >
        <div class="pricing-header">
          <p class="pricing-eyebrow">
            INVESTISSEZ DANS VOTRE PRÉSENCE EN LIGNE
          </p>

          <h2 class="pricing-title">MES OFFRES <span>& TARIFS.</span></h2>

          <p class="pricing-description">
            Des solutions adaptées à vos besoins pour donner vie à vos projets
            numériques.
          </p>
        </div>

        <div class="pricing-grid">
          <!-- OFFRE 01 : LANDING PAGE -->
          <article class="pricing-card pricing-card--basic">
            <div class="pricing-card__top">
              <span class="pricing-number">01 / OFFRE</span>
              <h3 class="pricing-name">Landing Page</h3>
              <p class="pricing-summary">
                Une page conçue pour présenter votre offre et inciter vos
                visiteurs à passer à l'action.
              </p>
            </div>

            <div class="pricing-price">
              <span class="pricing-amount">50 000</span>
              <span class="pricing-currency">FCFA</span>
            </div>

            <p class="pricing-price-note">À partir de</p>

            <div class="pricing-divider"></div>

            <p class="pricing-features-title">CE QUI EST INCLUS</p>

            <ul class="pricing-features">
              <li>Design moderne et responsive</li>
              <li>Présentation de votre offre</li>
              <li>Sections orientées conversion</li>
              <li>Boutons d'action et contact</li>
              <li>Optimisation SEO de base</li>
            </ul>

            <a href="#contact" class="pricing-button">
              Engager une discussion
              <span aria-hidden="true">↗</span>
            </a>
          </article>

          <!-- OFFRE 02 : SITE VITRINE -->
          <article class="pricing-card pricing-card--featured">
            <div class="pricing-popular">LE PLUS DEMANDÉ</div>

            <div class="pricing-card__top">
              <span class="pricing-number">02 / OFFRE</span>
              <h3 class="pricing-name">Site vitrine</h3>
              <p class="pricing-summary">
                Un site professionnel pour présenter votre activité, valoriser
                votre image et développer votre présence en ligne.
              </p>
            </div>

            <div class="pricing-price">
              <span class="pricing-amount">100 000</span>
              <span class="pricing-currency">FCFA</span>
            </div>

            <p class="pricing-price-note">À partir de</p>

            <div class="pricing-divider"></div>

            <p class="pricing-features-title">CE QUI EST INCLUS</p>

            <ul class="pricing-features">
              <li>Design personnalisé et responsive</li>
              <li>Présentation de votre entreprise</li>
              <li>Plusieurs pages selon vos besoins</li>
              <li>Formulaire de contact</li>
              <li>Optimisation SEO de base</li>
              <li>Intégration des réseaux sociaux</li>
            </ul>

            <a href="#contact" class="pricing-button pricing-button--featured">
              Engager une discussion
              <span aria-hidden="true">↗</span>
            </a>
          </article>

          <!-- OFFRE 03 : APPLICATION WEB -->
          <article class="pricing-card pricing-card--custom">
            <div class="pricing-card__top">
              <span class="pricing-number">03 / OFFRE</span>
              <h3 class="pricing-name">Application web</h3>
              <p class="pricing-summary">
                Une solution interactive et personnalisée pour répondre à des
                besoins spécifiques.
              </p>
            </div>

            <div class="pricing-price pricing-price--quote">
              <span class="pricing-amount">Sur devis</span>
            </div>

            <p class="pricing-price-note">Selon la complexité du projet</p>

            <div class="pricing-divider"></div>

            <p class="pricing-features-title">SELON VOTRE PROJET</p>

            <ul class="pricing-features">
              <li>Interface interactive</li>
              <li>Fonctionnalités personnalisées</li>
              <li>Formulaires et gestion des données</li>
              <li>Tableaux de bord</li>
              <li>Développement évolutif</li>
            </ul>

            <a href="#contact" class="pricing-button">
              Engager une discussion
              <span aria-hidden="true">↗</span>
            </a>
          </article>
        </div>

        <p class="pricing-note mt-10">
          Chaque projet est unique. Les tarifs définitifs sont établis après
          discussion de vos besoins.
        </p>
      </section>

      <!-- SECTION : WORK PROCESS -->
      <section
        class="process-section"
        id="process"
        aria-label="Mon processus de travail"
      >
        <div class="process-container">
          <!-- Partie gauche : présentation -->
          <div class="process-intro">
            <p class="process-eyebrow">
              <span></span>
              MA MÉTHODE DE TRAVAIL
            </p>

            <h2 class="process-title">
              De l'idée à une solution
              <span>concrète</span> et
              <span>performante.</span>
            </h2>

            <p class="process-description">
              Chaque projet mérite une approche réfléchie. Je vous accompagne à
              chaque étape, de la compréhension de vos besoins jusqu'à la
              livraison de votre solution.
            </p>

            <a href="#contact" class="process-link">
              Parlons de votre projet
              <span>↗</span>
            </a>
          </div>

          <!-- Partie droite : diagramme circulaire -->
          <div
            class="process-visual"
            aria-label="Les quatre étapes de mon processus"
          >
            <div class="process-orbit" aria-hidden="true"></div>

            <div class="process-center" aria-hidden="true">
              <div class="process-center__inner">
                <span>J.</span>
              </div>
              <p>WORK PROCESS</p>
            </div>

            <!-- Étape 1 -->
            <article class="process-step process-step--one">
              <span class="process-step__icon">
                <svg
                  viewBox="0 0 24 24"
                  fill="none"
                  stroke="currentColor"
                  stroke-width="1.7"
                  stroke-linecap="round"
                  stroke-linejoin="round"
                >
                  <path d="M8 10h8M8 14h5" />
                  <path
                    d="M5 4h14a2 2 0 0 1 2 2v12a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2Z"
                  />
                </svg>
              </span>
              <div class="process-step__text">
                <span class="process-step__number">01</span>
                <h3>Échange & cadrage</h3>
                <p>Comprendre vos besoins</p>
              </div>
            </article>

            <!-- Étape 2 -->
            <article class="process-step process-step--two">
              <span class="process-step__icon">
                <svg
                  viewBox="0 0 24 24"
                  fill="none"
                  stroke="currentColor"
                  stroke-width="1.7"
                  stroke-linecap="round"
                  stroke-linejoin="round"
                >
                  <path d="m15 5 4 4" />
                  <path d="m4 20 4.5-1 10-10a2.8 2.8 0 0 0-4-4l-10 10L4 20Z" />
                  <path d="M13 7 17 11" />
                </svg>
              </span>
              <div class="process-step__text">
                <span class="process-step__number">02</span>
                <h3>Conception</h3>
                <p>Imaginer la solution</p>
              </div>
            </article>

            <!-- Étape 3 -->
            <article class="process-step process-step--three">
              <span class="process-step__icon">
                <svg
                  viewBox="0 0 24 24"
                  fill="none"
                  stroke="currentColor"
                  stroke-width="1.7"
                  stroke-linecap="round"
                  stroke-linejoin="round"
                >
                  <path d="m8 8-4 4 4 4" />
                  <path d="m16 8 4 4-4 4" />
                  <path d="m14 5-4 14" />
                </svg>
              </span>
              <div class="process-step__text">
                <span class="process-step__number">03</span>
                <h3>Développement</h3>
                <p>Donner vie au projet</p>
              </div>
            </article>

            <!-- Étape 4 -->
            <article class="process-step process-step--four">
              <span class="process-step__icon">
                <svg
                  viewBox="0 0 24 24"
                  fill="none"
                  stroke="currentColor"
                  stroke-width="1.7"
                  stroke-linecap="round"
                  stroke-linejoin="round"
                >
                  <path d="m5 12 4 4L19 6" />
                  <path d="M12 22a10 10 0 1 0-10-10" />
                </svg>
              </span>
              <div class="process-step__text">
                <span class="process-step__number">04</span>
                <h3>Livraison & suivi</h3>
                <p>Tester et finaliser</p>
              </div>
            </article>
          </div>
        </div>
      </section>

      <!-- ========================================
     SECTION : PROJETS RÉCENTS
======================================== -->

      <section class="projects-section" id="projects">
        <div class="projects-container">
          <!-- En-tête -->
          <header class="projects-header">
            <div class="projects-heading">
              <p class="projects-eyebrow">
                <span></span>
                PORTFOLIO / SÉLECTION
              </p>

              <h2 class="projects-title">
                DES PROJETS.<br />
                <span>DES SOLUTIONS.</span>
              </h2>
            </div>

            <p class="projects-intro">
              Quelques réalisations qui illustrent mon approche du développement
              web : transformer des idées en expériences numériques utiles,
              modernes et accessibles.
            </p>
          </header>

          <!-- Projet vedette -->
          <article class="featured-project project-reveal">
            <a
              href="#"
              class="featured-project__visual"
              aria-label="Découvrir le projet Portfolio Antipas OKE"
              target="_blank"
              rel="noopener noreferrer"
            >
              <img
                src="/assets/projects/antipas-preview.webp"
                alt="Aperçu du site portfolio d'Antipas OKE"
                loading="lazy"
              />

              <span class="project-visual-label">
                <span class="project-status-dot"></span>
                PROJET VEDETTE
              </span>

              <span class="project-visual-arrow" aria-hidden="true"> ↗ </span>
            </a>

            <div class="featured-project__content">
              <div class="project-meta">
                <span class="project-category">SITE VITRINE</span>
                <span class="project-number">01 / 03</span>
              </div>

              <h3 class="featured-project__title">
                Portfolio professionnel
                <span>Antipas OKE</span>
              </h3>

              <p class="featured-project__description">
                Conception d'un site vitrine élégant pour un rédacteur
                publicitaire indépendant. L'objectif : valoriser ses services,
                présenter ses réalisations et faciliter la prise de contact.
              </p>

              <div class="project-technologies">
                <span>React</span>
                <span>Tailwind CSS</span>
                <span>Responsive Design</span>
              </div>

              <div class="featured-project__footer">
                <span class="project-type">Développement web</span>

                <a
                  href="#"
                  class="project-link"
                  target="_blank"
                  rel="noopener noreferrer"
                >
                  Découvrir le projet
                  <span>↗</span>
                </a>
              </div>
            </div>
          </article>

          <!-- Autres projets -->
          <div class="projects-secondary">
            <!-- Projet 2 -->
            <article class="project-card project-reveal">
              <a
                href="#"
                class="project-card__visual"
                aria-label="Découvrir le projet Barbershop"
                target="_blank"
                rel="noopener noreferrer"
              >
                <img
                  src="/assets/projects/barbershop-preview.webp"
                  alt="Aperçu du site web Barbershop"
                  loading="lazy"
                />

                <span class="project-visual-arrow" aria-hidden="true"> ↗ </span>
              </a>

              <div class="project-card__content">
                <div class="project-meta">
                  <span class="project-category">SITE WEB</span>
                  <span class="project-number">02 / 03</span>
                </div>

                <h3 class="project-card__title">Barbershop</h3>

                <p class="project-card__description">
                  Refonte et intégration d'une interface de salon de coiffure
                  avec une attention particulière au responsive design et aux
                  animations.
                </p>

                <div class="project-technologies">
                  <span>HTML</span>
                  <span>Tailwind CSS</span>
                  <span>JavaScript</span>
                  <span>GSAP</span>
                </div>

                <a
                  href="#"
                  class="project-link"
                  target="_blank"
                  rel="noopener noreferrer"
                >
                  Voir le projet <span>↗</span>
                </a>
              </div>
            </article>

            <!-- Projet 3 -->
            <article class="project-card project-reveal">
              <a
                href="#"
                class="project-card__visual"
                aria-label="Découvrir le projet Catalogue de mémoires"
                target="_blank"
                rel="noopener noreferrer"
              >
                <img
                  src="/assets/projects/catalogue-preview.webp"
                  alt="Aperçu de l'application de catalogue de mémoires"
                  loading="lazy"
                />

                <span class="project-visual-arrow" aria-hidden="true"> ↗ </span>
              </a>

              <div class="project-card__content">
                <div class="project-meta">
                  <span class="project-category">APPLICATION WEB</span>
                  <span class="project-number">03 / 03</span>
                </div>

                <h3 class="project-card__title">Catalogue de mémoires</h3>

                <p class="project-card__description">
                  Développement d'un outil de gestion et de consultation de
                  données documentaires pour faciliter la recherche de mémoires
                  académiques.
                </p>

                <div class="project-technologies">
                  <span>Python</span>
                  <span>FastAPI</span>
                  <span>Excel</span>
                </div>

                <a
                  href="#"
                  class="project-link"
                  target="_blank"
                  rel="noopener noreferrer"
                >
                  Voir le projet <span>↗</span>
                </a>
              </div>
            </article>
          </div>

          <!-- Bas de section -->
          <div class="projects-bottom">
            <p>
              Chaque projet est une nouvelle occasion d'apprendre et de créer.
            </p>

            <a href="#contact" class="projects-contact-link">
              Vous avez un projet ?
              <span>Discutons-en ↗</span>
            </a>
          </div>
        </div>
      </section>
      <section
        class="testimonials-section"
        id="testimonials"
        aria-label="Témoignages clients"
      >
        <div class="testimonials-container">
          <!-- En-tête -->
          <header class="testimonials-header">
            <p class="testimonials-eyebrow">
              <span></span>
              RETOURS D'EXPÉRIENCE
              <span></span>
            </p>

            <h2 class="testimonials-title">
              La confiance se construit
              <span>projet après projet.</span>
            </h2>

            <p class="testimonials-subtitle">
              Chaque collaboration est une occasion de créer quelque chose
              d'utile et de durable.
            </p>
          </header>

          <!-- Profils / navigation -->
          <div class="testimonials-people" aria-label="Choisir un témoignage">
            <button
              class="testimonial-person"
              type="button"
              data-testimonial="0"
              aria-label="Témoignage de Client 1"
              aria-pressed="true"
            >
              <span class="testimonial-avatar">C1</span>
            </button>

            <button
              class="testimonial-person"
              type="button"
              data-testimonial="1"
              aria-label="Témoignage de Client 2"
              aria-pressed="false"
            >
              <span class="testimonial-avatar">C2</span>
            </button>

            <button
              class="testimonial-person"
              type="button"
              data-testimonial="2"
              aria-label="Témoignage de Client 3"
              aria-pressed="false"
            >
              <span class="testimonial-avatar">C3</span>
            </button>
          </div>

          <!-- Carte de témoignage -->
          <div class="testimonial-card">
            <div class="testimonial-card__top">
              <span class="testimonial-quote-icon" aria-hidden="true">“</span>

              <div class="testimonial-rating" aria-label="Note non renseignée">
                <span>★★★★★</span>
              </div>
            </div>

            <div
              class="testimonial-content"
              aria-live="polite"
              aria-atomic="true"
            >
              <h3 class="testimonial-name">Nom du client</h3>
              <p class="testimonial-role">Projet réalisé ensemble</p>

              <blockquote class="testimonial-quote">
                Votre témoignage apparaîtra ici. Remplacez ce texte par un
                retour authentique d'un client après une collaboration.
              </blockquote>
            </div>

            <div class="testimonial-card__bottom">
              <span class="testimonial-counter">01 <i>/ 03</i></span>

              <div class="testimonial-controls">
                <button
                  class="testimonial-arrow testimonial-prev"
                  type="button"
                  aria-label="Témoignage précédent"
                >
                  <svg
                    viewBox="0 0 24 24"
                    fill="none"
                    stroke="currentColor"
                    stroke-width="2"
                    stroke-linecap="round"
                    stroke-linejoin="round"
                  >
                    <path d="m15 18-6-6 6-6" />
                  </svg>
                </button>

                <button
                  class="testimonial-arrow testimonial-next"
                  type="button"
                  aria-label="Témoignage suivant"
                >
                  <svg
                    viewBox="0 0 24 24"
                    fill="none"
                    stroke="currentColor"
                    stroke-width="2"
                    stroke-linecap="round"
                    stroke-linejoin="round"
                  >
                    <path d="m9 18 6-6-6-6" />
                  </svg>
                </button>
              </div>
            </div>
          </div>

          <p class="testimonials-note">
            Votre expérience pourrait être le prochain témoignage.
            <a href="#contact">Parlons de votre projet ↗</a>
          </p>
        </div>
      </section>
    </main>

    <!-- SECTION : TESTIMONIALS -->

    <!-- FOOTER -->
    <footer class="portfolio-footer" id="contact">
      <div class="footer-container">
        <!-- Présentation -->
        <div class="footer-brand">
          <a href="#hero" class="footer-logo"> JULIO<span>.</span> </a>

          <p class="footer-description">
            Développeur web passionné, je conçois des sites et des interfaces
            modernes, responsives et utiles pour donner vie à vos projets
            numériques.
          </p>

          <p class="footer-location">
            <svg
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              stroke-width="1.7"
              stroke-linecap="round"
              stroke-linejoin="round"
            >
              <path d="M20 10c0 5-8 12-8 12S4 15 4 10a8 8 0 1 1 16 0Z" />
              <circle cx="12" cy="10" r="2.5" />
            </svg>
            Abomey-Calavi, Bénin
          </p>
        </div>

        <!-- Services -->
        <div class="footer-column">
          <h2 class="footer-heading">SERVICES</h2>
          <ul class="footer-links">
            <li><a href="#services">Création web</a></li>
            <li><a href="#services">Refonte web</a></li>
            <li><a href="#services">Interfaces interactives</a></li>
            <li><a href="#pricing">Offres & tarifs</a></li>
          </ul>
        </div>

        <!-- Navigation -->
        <div class="footer-column">
          <h2 class="footer-heading">NAVIGATION</h2>
          <ul class="footer-links">
            <li><a href="#hero">Accueil</a></li>
            <li><a href="#about">À propos</a></li>
            <li><a href="#services">Mes services</a></li>
            <li><a href="#process">Mon processus</a></li>
            <li><a href="#pricing">Tarifs</a></li>
          </ul>
        </div>

        <!-- Contact -->
        <div class="footer-column footer-contact">
          <h2 class="footer-heading">CONTACT</h2>
          <ul class="footer-links">
            <li>
              <a href="mailto:vzoungla@gmail.com"> Email </a>
            </li>
            <li>
              <a href="#pricing">Discuter d'un projet</a>
            </li>
            <li>
              <span>Abomey-Calavi, Bénin</span>
            </li>
          </ul>
        </div>
      </div>

      <!-- Bas du footer -->
      <div class="footer-bottom">
        <p class="footer-copyright">
          © <span id="current-year">2026</span> Julio. Tous droits réservés.
        </p>

        <div class="footer-socials" aria-label="Réseaux sociaux">
          <!-- Remplace les # par tes véritables liens -->
          <a
            href="#"
            aria-label="LinkedIn"
            target="_blank"
            rel="noopener noreferrer"
          >
            <svg viewBox="0 0 24 24" fill="currentColor">
              <path
                d="M5.2 3.5a2.2 2.2 0 1 0 0 4.4 2.2 2.2 0 0 0 0-4.4ZM3.4 9.5h3.7v11H3.4v-11Zm6 0H13v1.5h.1c.5-.9 1.7-1.8 3.5-1.8 3.7 0 4.4 2.4 4.4 5.5v5.8h-3.7v-5.2c0-1.2 0-2.8-1.8-2.8s-2.1 1.3-2.1 2.7v5.3H9.4v-11Z"
              />
            </svg>
          </a>

          <a
            href="#"
            aria-label="GitHub"
            target="_blank"
            rel="noopener noreferrer"
          >
            <svg viewBox="0 0 24 24" fill="currentColor">
              <path
                d="M12 .8a11.2 11.2 0 0 0-3.5 21.8c.6.1.8-.2.8-.6v-2.1c-3.3.7-4-1.4-4-1.4-.5-1.3-1.3-1.6-1.3-1.6-1.1-.8.1-.8.1-.8 1.2.1 1.8 1.2 1.8 1.2 1.1 1.8 2.8 1.3 3.5 1 .1-.8.4-1.3.8-1.6-2.6-.3-5.3-1.3-5.3-5.8 0-1.3.5-2.4 1.2-3.2-.1-.3-.5-1.5.1-3.1 0 0 1-.3 3.3 1.2a11.5 11.5 0 0 1 6 0c2.3-1.5 3.3-1.2 3.3-1.2.6 1.6.2 2.8.1 3.1.8.8 1.2 1.9 1.2 3.2 0 4.5-2.7 5.5-5.3 5.8.4.4.8 1.1.8 2.2V22c0 .4.2.7.8.6A11.2 11.2 0 0 0 12 .8Z"
              />
            </svg>
          </a>

          <a
            href="#"
            aria-label="Instagram"
            target="_blank"
            rel="noopener noreferrer"
          >
            <svg
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              stroke-width="1.8"
              stroke-linecap="round"
              stroke-linejoin="round"
            >
              <rect x="3" y="3" width="18" height="18" rx="5" />
              <circle cx="12" cy="12" r="4" />
              <circle cx="18" cy="6" r="1" fill="currentColor" stroke="none" />
            </svg>
          </a>
        </div>
      </div>
    </footer>

    <script type="module" src="/src/js/main.js"></script>
  </body>
</html>
'@

Set-Content -Path "index.html" -Value $html -Encoding UTF8

$cssOriginal = @'
@import "tailwindcss";
@plugin "daisyui";

/* Identité visuelle et styles d'origine du portfolio */
/* =========================================================
   1. VARIABLES ET BASE
========================================================= */

:root {
  --lime: #d5ff32;
  --black: #080a08;
  --panel: #171717;
  --surface: #202320;
  --orange: #f58b00;
  --white: #f7f7f7;
  --muted: #aaa;
  --font: "Inter", sans-serif;
}

* {
  box-sizing: border-box;
}

html {
  scroll-behavior: smooth;
  scroll-snap-type: none;
  background: var(--black);
}

body {
  margin: 0;
  background: var(--black);
  color: var(--white);
  font-family: var(--font);
  overflow-x: hidden;
}

.page-section {
  position: relative;
  width: 100%;
  min-height: 100svh;
  height: 100svh;
  overflow: hidden;
  isolation: isolate;
  scroll-snap-align: start;
  scroll-snap-stop: always;
}

a {
  -webkit-tap-highlight-color: transparent;
}

/* =========================================================
   2. HERO
========================================================= */

.hero {
  background: var(--black);
  border-radius: 0;
}

.hero__portrait {
  position: absolute;
  z-index: -2;
  top: 0;
  right: 0;
  width: min(76%, 1120px);
  height: 100%;
  object-fit: cover;
  object-position: center 18%;
  will-change: transform;
}

.hero::before {
  content: "";
  position: absolute;
  inset: 0;
  z-index: -1;
  pointer-events: none;
  background:
    linear-gradient(
      90deg,
      #080a08 0%,
      rgba(8, 10, 8, 0.98) 20%,
      rgba(8, 10, 8, 0.82) 35%,
      rgba(8, 10, 8, 0.12) 63%,
      transparent 78%
    ),
    linear-gradient(0deg, rgba(8, 10, 8, 0.72) 0%, transparent 28%);
}

.hero__intro {
  position: absolute;
  top: 26%;
  left: clamp(32px, 8vw, 120px);
  z-index: 2;
  max-width: 600px;
}

.hero__eyebrow {
  display: flex;
  align-items: center;
  gap: 7px;
  margin: 0 0 15px;
  color: var(--lime);
  font-size: clamp(13px, 1.15vw, 16px);
  font-weight: 500;
}

.hero__title {
  margin: 0;
  font-size: clamp(54px, 7.3vw, 104px);
  line-height: 0.96;
  font-weight: 800;
  letter-spacing: -0.065em;
}

.hero__button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  margin-top: 30px;
  padding: 13px 23px;
  min-height: 44px;
  border-radius: 50px;
  background: var(--lime);
  color: #111;
  font-size: 12px;
  font-weight: 700;
  text-decoration: none;
  transition:
    transform 0.25s ease,
    background 0.25s ease;
}

.hero__button:hover {
  transform: translateY(-3px);
  background: #e5ff8d;
}

.hero__toolbar {
  position: absolute;
  top: 7%;
  right: clamp(28px, 6vw, 90px);
  z-index: 3;
  width: 150px;
  padding: 13px 15px;
  border: 1px solid rgba(255, 255, 255, 0.07);
  border-radius: 13px;
  background: rgba(24, 25, 24, 0.48);
  backdrop-filter: blur(14px);
}

.toolbar__label {
  margin: 0 0 9px;
  color: #a5a5a5;
  text-align: center;
  font-size: 9px;
  letter-spacing: 0.12em;
}

.toolbar__icons {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  justify-items: center;
  gap: 5px;
}

.toolbar__item {
  display: grid;
  place-items: center;
  width: 29px;
  height: 27px;
  padding: 0;
  border: 0;
  border-radius: 50%;
  background: transparent;
  color: #aaa;
  cursor: pointer;
  transition:
    color 0.2s ease,
    background 0.2s ease,
    transform 0.2s ease;
}

.toolbar__item svg {
  width: 14px;
  height: 14px;
}

.toolbar__item:hover {
  transform: translateY(-2px);
}

.toolbar__item:hover,
.toolbar__item.active {
  color: #111;
  background: #fff;
}

.hero__description {
  position: absolute;
  bottom: 8%;
  left: clamp(32px, 8vw, 120px);
  z-index: 2;
  max-width: 260px;
  margin: 0;
  color: rgba(255, 255, 255, 0.68);
  font-size: 11px;
  line-height: 1.65;
}

.hero__stats {
  position: absolute;
  right: clamp(32px, 7vw, 105px);
  bottom: 8%;
  z-index: 2;
  display: grid;
  grid-template-columns: repeat(3, minmax(90px, 1fr));
  gap: clamp(20px, 4vw, 65px);
  width: min(48%, 650px);
}

.hero-stat {
  padding-bottom: 11px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.18);
}

.hero-stat__number {
  margin: 0 0 7px;
  font-size: clamp(24px, 3vw, 38px);
  font-weight: 700;
  letter-spacing: -0.06em;
}

.hero-stat__label {
  margin: 0;
  color: rgba(255, 255, 255, 0.65);
  font-size: 10px;
  white-space: nowrap;
}

/* =========================================================
   3. ABOUT
========================================================= */

.about {
  background: var(--panel);
}

.about__grid {
  position: absolute;
  top: 10%;
  right: 7%;
  z-index: -2;
  display: grid;
  grid-template-columns: repeat(3, clamp(45px, 6vw, 85px));
  grid-template-rows: repeat(3, clamp(45px, 6vw, 85px));
  opacity: 0.32;
}

.about__grid span {
  background: #252525;
}

.about__grid span:nth-child(even) {
  background: var(--panel);
}

.about__badge {
  position: absolute;
  z-index: 5;
  top: -52px;
  left: 50%;
  display: grid;
  place-items: center;
  width: 145px;
  height: 145px;
  border: 7px solid #292929;
  border-radius: 50%;
  background: var(--orange);
  transform: translateX(-50%);
}

.about__badge-inner {
  display: grid;
  place-items: center;
  width: 76px;
  height: 76px;
  border: 2px solid rgba(255, 255, 255, 0.4);
  border-radius: 50%;
  color: #fff;
  font-size: 32px;
  font-weight: 800;
}

.about__content {
  position: relative;
  z-index: 2;
  display: grid;
  grid-template-columns: 48% 52%;
  width: 100%;
  height: 100%;
  min-height: 100svh;
}

.about__left {
  align-self: center;
  max-width: 650px;
  padding: 8vh 0 7vh clamp(32px, 8vw, 120px);
}

.about__eyebrow {
  margin: 0 0 10px;
  color: #707070;
  font-size: clamp(19px, 2vw, 27px);
  font-weight: 700;
}

.about__title {
  margin: 0 0 22px;
  font-size: clamp(45px, 5vw, 70px);
  line-height: 1;
  font-weight: 800;
  letter-spacing: -0.055em;
  text-transform: uppercase;
}

.about__description {
  max-width: 460px;
  margin: 0;
  color: #b5b5b5;
  font-size: clamp(13px, 1.05vw, 15px);
  line-height: 1.8;
}

.about__stats {
  display: flex;
  flex-direction: column;
  max-width: 440px;
  margin-top: 27px;
}

.about-stat {
  display: flex;
  align-items: center;
  gap: 14px;
  min-height: 76px;
  border-bottom: 1px solid #303030;
}

.about-stat__check {
  display: grid;
  flex: 0 0 25px;
  place-items: center;
  width: 25px;
  height: 25px;
  border-radius: 50%;
  background: #fff;
  color: #171717;
}

.about-stat__check svg {
  width: 15px;
  height: 15px;
}

.about-stat__number {
  min-width: 92px;
  margin: 0;
  font-size: clamp(26px, 2.6vw, 36px);
  font-weight: 800;
  letter-spacing: -0.05em;
}

.about-stat__label {
  margin: 0 0 0 4px;
  color: #eee;
  font-size: clamp(11px, 1vw, 14px);
  font-weight: 600;
}

.about__right {
  position: relative;
  min-width: 0;
  height: 100%;
  overflow: hidden;
}

.about__portrait {
  position: absolute;
  inset: 0;
  z-index: -1;
  width: 100%;
  height: 100%;
  object-fit: cover;
  object-position: 50% center;
  filter: grayscale(1);
  opacity: 0.9;
}

.about__right::before {
  content: "";
  position: absolute;
  inset: 0;
  z-index: 0;
  pointer-events: none;
  background:
    linear-gradient(
      90deg,
      var(--panel) 0%,
      rgba(23, 23, 23, 0.42) 15%,
      transparent 50%
    ),
    linear-gradient(0deg, var(--panel) 0%, transparent 25%);
}

.about__decoration {
  position: absolute;
  z-index: 2;
  pointer-events: none;
}

.about__decoration--top {
  top: 24%;
  right: 34%;
  width: 48px;
  height: 38px;
}

.about__decoration--bottom {
  right: 12%;
  bottom: 24%;
  width: 80px;
  height: 48px;
}

.about__decoration svg {
  width: 100%;
  height: 100%;
  overflow: visible;
}

.about__decoration path {
  fill: none;
  stroke: #fff;
  stroke-width: 2;
  stroke-linecap: round;
}

.about__decoration path:last-child {
  stroke: var(--orange);
}

/* =========================================================
   4. SERVICES
========================================================= */

.services-section {
  position: relative;
  min-height: 100svh;
  overflow: hidden;
  padding: clamp(28px, 4vw, 58px) clamp(22px, 7.2vw, 112px);
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  isolation: isolate;
  color: var(--white);
  background: var(--black);
  font-family: var(--font);
}

.services-section::before {
  content: "";
  position: absolute;
  width: 560px;
  height: 560px;
  right: -260px;
  top: 8%;
  border-radius: 50%;
  background: var(--lime);
  opacity: 0.055;
  filter: blur(100px);
  z-index: -1;
  pointer-events: none;
}

.services-nav {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 20px;
  font-size: 11px;
  font-weight: 600;
  letter-spacing: 0.08em;
  text-transform: uppercase;
}

.services-nav a {
  text-decoration: none;
}

.brand {
  color: var(--white);
}

.brand span {
  color: var(--lime);
}

.nav-center {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 7px;
  color: var(--muted);
  font-size: 9px;
}

.nav-line {
  width: 72px;
  height: 2px;
  background: var(--lime);
  border-radius: 10px;
}

.contact-link {
  color: var(--white);
  transition: color 0.25s ease;
}

.contact-link:hover {
  color: var(--lime);
}

.services-intro {
  display: flex;
  justify-content: space-between;
  align-items: end;
  gap: 28px;
  margin: clamp(36px, 5vw, 72px) 0 28px;
}

.eyebrow {
  display: inline-flex;
  align-items: center;
  gap: 9px;
  color: var(--lime);
  font-size: 10px;
  font-weight: 600;
  letter-spacing: 0.17em;
  text-transform: uppercase;
  margin-bottom: 18px;
}

.eyebrow::before {
  content: "";
  width: 22px;
  height: 1px;
  background: var(--lime);
}

.services-title {
  margin: 0;
  max-width: 700px;
  font-size: clamp(42px, 6.1vw, 88px);
  line-height: 0.91;
  letter-spacing: -0.075em;
  font-weight: 800;
  text-transform: uppercase;
}

.services-title span {
  display: block;
  color: var(--lime);
}

.intro-action {
  flex: 0 0 auto;
  margin-bottom: 5px;
  display: inline-flex;
  align-items: center;
  gap: 20px;
  padding: 14px 19px;
  border-radius: 3px;
  color: #171717;
  background: var(--lime);
  text-decoration: none;
  text-transform: uppercase;
  font-size: 10px;
  font-weight: 700;
  transition:
    transform 0.25s ease,
    background 0.25s ease;
}

.intro-action:hover {
  transform: translateY(-4px);
  background: #e5ff8d;
}

.intro-action span {
  font-size: 17px;
  line-height: 10px;
}

.cards-stage {
  position: relative;
  width: 100%;
  height: clamp(330px, 36vw, 440px);
  margin: 0 auto;
  perspective: 1200px;
}

.service-card {
  position: absolute;
  top: 0;
  left: 50%;
  width: min(30%, 360px);
  height: 100%;
  overflow: hidden;
  border: 1px solid rgba(255, 255, 255, 0.09);
  border-radius: 7px;
  background: var(--surface);
  transform: translateX(-50%);
  transform-origin: center center;
  will-change: transform;
  box-shadow: 0 22px 60px rgba(0, 0, 0, 0.32);
}

.service-card::before {
  content: "";
  position: absolute;
  inset: 0;
  z-index: 1;
  background:
    linear-gradient(
      180deg,
      rgba(8, 10, 8, 0.48) 0%,
      rgba(8, 10, 8, 0.3) 24%,
      rgba(8, 10, 8, 0.72) 57%,
      rgba(8, 10, 8, 0.97) 100%
    ),
    linear-gradient(90deg, rgba(8, 10, 8, 0.34), rgba(8, 10, 8, 0.05) 75%);
  pointer-events: none;
}

.service-card img {
  position: absolute;
  inset: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
  filter: saturate(0.78);
  transition:
    transform 0.7s cubic-bezier(0.2, 0.7, 0.2, 1),
    filter 0.7s ease;
}

.service-card:hover img {
  transform: scale(1.06);
  filter: saturate(1);
}

.card-content {
  position: absolute;
  z-index: 2;
  inset: 0;
  padding: clamp(18px, 2vw, 27px);
  display: flex;
  flex-direction: column;
}

.card-top {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 12px;
}

.card-title {
  margin: 0;
  font-size: clamp(17px, 1.65vw, 23px);
  line-height: 1.15;
  font-weight: 600;
  letter-spacing: -0.045em;
  text-transform: uppercase;
}

.card-index {
  color: var(--lime);
  font-size: clamp(24px, 2.5vw, 36px);
  font-weight: 700;
  letter-spacing: -0.06em;
}

.card-description {
  margin: auto 0 17px;
  max-width: 310px;
  padding: 12px 14px;
  border-left: 2px solid var(--lime);
  background: rgba(8, 10, 8, 0.72);
  color: rgba(255, 255, 255, 0.98);
  text-shadow: 0 1px 8px rgba(0, 0, 0, 0.35);
  font-size: 14px;
  line-height: 1.75;
}

.card-services {
  display: grid;
  gap: 0;
  margin: 0;
  padding: 0;
  list-style: none;
}

.card-services li {
  padding: 10px 11px;
  margin-top: 3px;
  border-top: 1px solid rgba(255, 255, 255, 0.13);
  background: rgba(8, 10, 8, 0.55);
  color: rgba(255, 255, 255, 0.96);
  font-size: 11px;
  font-weight: 500;
  letter-spacing: 0.045em;
  text-transform: uppercase;
}

.services-bottom {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 20px;
  margin-top: 22px;
  color: var(--muted);
  font-size: 9px;
  letter-spacing: 0.1em;
  text-transform: uppercase;
}

.scroll-note {
  display: flex;
  align-items: center;
  gap: 10px;
}

.scroll-dot {
  width: 6px;
  height: 6px;
  border-radius: 50%;
  background: var(--lime);
  box-shadow: 0 0 14px var(--lime);
}

.bottom-count {
  color: var(--lime);
}

/* ========================================
   SECTION 4 : OFFRES & TARIFS
======================================== */

.pricing-section {
  --pricing-accent: var(--lime, #d5ff32);
  --pricing-bg: var(--black, #080a08);
  --pricing-card: var(--panel, #171717);
  --pricing-text: var(--white, #f7f7f7);
  --pricing-muted: var(--muted, #aaa);

  position: relative;
  min-height: 100svh;
  height: auto;
  overflow: hidden;
  padding: clamp(80px, 9vw, 125px) clamp(20px, 7vw, 110px);
  display: flex;
  flex-direction: column;
  justify-content: center;
  gap: 48px;
  background: var(--pricing-bg);
  color: var(--pricing-text);
  font-family: inherit;
}

.pricing-section::before {
  content: "";
  position: absolute;
  width: 500px;
  height: 500px;
  top: -280px;
  right: -150px;
  border-radius: 50%;
  background: var(--pricing-accent);
  opacity: 0.055;
  filter: blur(120px);
  pointer-events: none;
}

.pricing-header {
  position: relative;
  z-index: 1;
  max-width: 720px;
  margin: 0 auto;
  text-align: center;
}

.pricing-eyebrow {
  margin-bottom: 15px;
  color: var(--pricing-accent);
  font-size: 11px;
  font-weight: 700;
  letter-spacing: 2.5px;
}

.pricing-title {
  margin: 0;
  font-size: clamp(34px, 5vw, 62px);
  line-height: 1.05;
  font-weight: 900;
  letter-spacing: -2.5px;
}

.pricing-title span {
  color: var(--pricing-accent);
}

.pricing-description {
  max-width: 520px;
  margin: 18px auto 0;
  color: var(--pricing-muted);
  font-size: 14px;
  line-height: 1.8;
}

/* Grille des cartes */

.pricing-grid {
  position: relative;
  z-index: 1;
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  align-items: stretch;
  gap: 20px;
  width: 100%;
  max-width: 1180px;
  margin: 0 auto;
}

.pricing-card {
  position: relative;
  display: flex;
  flex-direction: column;
  min-width: 0;
  padding: 32px 27px 27px;
  border: 1px solid rgba(255, 255, 255, 0.09);
  border-radius: 18px;
  background: var(--pricing-card);
  transition:
    border-color 0.3s ease,
    transform 0.3s ease,
    background 0.3s ease;
}

.pricing-card:hover {
  transform: translateY(-7px);
  border-color: rgba(213, 255, 50, 0.45);
}

.pricing-card--featured {
  border: 1px solid var(--pricing-accent);
  background:
    linear-gradient(155deg, rgba(213, 255, 50, 0.09), transparent 45%),
    var(--pricing-card);
  box-shadow: 0 0 45px rgba(213, 255, 50, 0.07);
}

.pricing-card--featured:hover {
  border-color: var(--pricing-accent);
}

/* Badge de l'offre centrale */

.pricing-popular {
  position: absolute;
  top: -13px;
  left: 50%;
  transform: translateX(-50%);
  padding: 7px 15px;
  border-radius: 30px;
  background: var(--pricing-accent);
  color: var(--pricing-bg);
  font-size: 9px;
  font-weight: 900;
  letter-spacing: 1px;
  white-space: nowrap;
}

/* Informations des offres */

.pricing-card__top {
  min-height: 165px;
}

.pricing-number {
  display: inline-block;
  margin-bottom: 20px;
  color: var(--pricing-accent);
  font-size: 10px;
  font-weight: 700;
  letter-spacing: 1.5px;
}

.pricing-name {
  margin: 0 0 12px;
  color: var(--pricing-text);
  font-size: 23px;
  font-weight: 800;
  letter-spacing: -0.7px;
}

.pricing-summary {
  margin: 0;
  color: var(--pricing-muted);
  font-size: 12px;
  line-height: 1.8;
}

/* Prix */

.pricing-price {
  display: flex;
  align-items: baseline;
  flex-wrap: wrap;
  gap: 8px;
  min-height: 55px;
  margin-top: 22px;
}

.pricing-amount {
  color: var(--pricing-text);
  font-size: clamp(27px, 2.6vw, 36px);
  font-weight: 900;
  letter-spacing: -1.5px;
}

.pricing-card--featured .pricing-amount {
  color: var(--pricing-accent);
}

.pricing-currency {
  color: var(--pricing-muted);
  font-size: 12px;
  font-weight: 700;
}

.pricing-price--quote .pricing-amount {
  font-size: 32px;
}

.pricing-price-note {
  margin: 0;
  color: var(--pricing-muted);
  font-size: 11px;
}

/* Séparateur et prestations */

.pricing-divider {
  height: 1px;
  margin: 25px 0 22px;
  background: rgba(255, 255, 255, 0.1);
}

.pricing-features-title {
  margin: 0 0 18px;
  color: var(--pricing-text);
  font-size: 10px;
  font-weight: 800;
  letter-spacing: 1.5px;
}

.pricing-features {
  display: flex;
  flex-direction: column;
  gap: 14px;
  margin: 0 0 30px;
  padding: 0;
  list-style: none;
}

.pricing-features li {
  position: relative;
  padding-left: 25px;
  color: var(--pricing-muted);
  font-size: 12px;
  line-height: 1.5;
}

.pricing-features li::before {
  content: "✓";
  position: absolute;
  top: 0;
  left: 0;
  color: var(--pricing-accent);
  font-size: 14px;
  font-weight: 900;
}

/* Boutons */

.pricing-button {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  width: 100%;
  min-height: 49px;
  margin-top: auto;
  padding: 0 17px;
  border: 1px solid rgba(213, 255, 50, 0.5);
  border-radius: 7px;
  color: var(--pricing-accent);
  font-size: 11px;
  font-weight: 800;
  text-decoration: none;
  transition:
    background 0.25s ease,
    color 0.25s ease,
    border-color 0.25s ease;
}

.pricing-button span {
  font-size: 17px;
  transition: transform 0.25s ease;
}

.pricing-button:hover {
  background: var(--pricing-accent);
  color: var(--pricing-bg);
  border-color: var(--pricing-accent);
}

.pricing-button:hover span {
  transform: translate(3px, -3px);
}

.pricing-button--featured {
  background: var(--pricing-accent);
  color: var(--pricing-bg);
  border-color: var(--pricing-accent);
}

.pricing-button--featured:hover {
  background: transparent;
  color: var(--pricing-accent);
}

/* Note sous les offres */

.pricing-note {
  position: relative;
  z-index: 1;
  margin: -20px auto 0;
  color: var(--pricing-muted);
  font-size: 11px;
  line-height: 1.7;
  text-align: center;
}

/* ========================================
   RESPONSIVE
======================================== */

@media (max-width: 950px) {
  .pricing-section {
    padding-right: 30px;
    padding-left: 30px;
  }

  .pricing-grid {
    gap: 13px;
  }

  .pricing-card {
    padding: 28px 19px 22px;
  }

  .pricing-card__top {
    min-height: 185px;
  }

  .pricing-name {
    font-size: 20px;
  }

  .pricing-amount {
    font-size: 29px;
  }
}

@media (max-width: 760px) {
  .pricing-section {
    min-height: auto;
    padding: 85px 22px;
    gap: 38px;
  }

  .pricing-title {
    font-size: clamp(34px, 9vw, 48px);
    letter-spacing: -1.5px;
  }

  .pricing-grid {
    grid-template-columns: 1fr;
    max-width: 480px;
    gap: 27px;
  }

  .pricing-card {
    padding: 30px 25px 25px;
  }

  .pricing-card__top {
    min-height: auto;
  }

  .pricing-summary {
    max-width: 360px;
  }

  .pricing-price {
    margin-top: 25px;
  }

  .pricing-note {
    margin-top: -12px;
  }
}

@media (max-width: 390px) {
  .pricing-section {
    padding-right: 16px;
    padding-left: 16px;
  }

  .pricing-card {
    padding-right: 20px;
    padding-left: 20px;
  }

  .pricing-amount {
    font-size: 28px;
  }
}

/* ========================================
   WORK PROCESS
======================================== */

.process-section {
  --process-accent: var(--lime, #d5ff32);
  --process-bg: var(--black, #080a08);
  --process-text: var(--white, #f7f7f7);
  --process-muted: var(--muted, #aaa);

  position: relative;
  min-height: 650px;
  padding: clamp(85px, 10vw, 140px) clamp(25px, 8vw, 130px);
  display: flex;
  align-items: center;
  overflow: hidden;
  background: var(--process-bg);
  color: var(--process-text);
  font-family: inherit;
}

.process-container {
  width: 100%;
  max-width: 1150px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: 0.9fr 1.1fr;
  align-items: center;
  gap: clamp(50px, 9vw, 130px);
}

/* INTRODUCTION */

.process-intro {
  max-width: 440px;
}

.process-eyebrow {
  display: flex;
  align-items: center;
  gap: 12px;
  margin: 0 0 48px;
  color: var(--process-accent);
  font-size: 10px;
  font-weight: 800;
  letter-spacing: 2px;
}

.process-eyebrow span {
  width: 25px;
  height: 1px;
  background: var(--process-accent);
}

.process-title {
  margin: 0;
  font-size: clamp(38px, 4.5vw, 62px);
  line-height: 1.12;
  font-weight: 800;
  letter-spacing: -2.8px;
}

.process-title span {
  color: var(--process-accent);
}

.process-description {
  max-width: 390px;
  margin: 28px 0 30px;
  color: var(--process-muted);
  font-size: 13px;
  line-height: 1.9;
}

.process-link {
  display: inline-flex;
  align-items: center;
  gap: 18px;
  color: var(--process-text);
  font-size: 12px;
  font-weight: 700;
  text-decoration: none;
  transition: color 0.25s ease;
}

.process-link span {
  color: var(--process-accent);
  font-size: 19px;
  transition: transform 0.25s ease;
}

.process-link:hover {
  color: var(--process-accent);
}

.process-link:hover span {
  transform: translate(4px, -4px);
}

/* DIAGRAMME CIRCULAIRE */

.process-visual {
  position: relative;
  width: 100%;
  max-width: 470px;
  aspect-ratio: 1;
  margin: 0 auto;
}

.process-orbit {
  position: absolute;
  inset: 12%;
  border: 1px solid rgba(213, 255, 50, 0.22);
  border-radius: 50%;
}

.process-orbit::before,
.process-orbit::after {
  content: "";
  position: absolute;
  inset: 8%;
  border: 1px dashed rgba(213, 255, 50, 0.08);
  border-radius: 50%;
}

.process-center {
  position: absolute;
  top: 50%;
  left: 50%;
  z-index: 2;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 13px;
  transform: translate(-50%, -50%);
}

.process-center__inner {
  width: 76px;
  height: 76px;
  display: grid;
  place-items: center;
  border: 7px solid rgba(213, 255, 50, 0.16);
  border-radius: 50%;
  background: var(--process-accent);
  box-shadow: 0 0 35px rgba(213, 255, 50, 0.16);
}

.process-center__inner span {
  color: var(--process-bg);
  font-size: 30px;
  font-weight: 900;
  letter-spacing: -2px;
}

.process-center > p {
  margin: 0;
  color: var(--process-muted);
  font-size: 9px;
  font-weight: 800;
  letter-spacing: 2px;
}

/* ÉTAPES */

.process-step {
  position: absolute;
  z-index: 3;
  display: flex;
  flex-direction: column;
  align-items: center;
  width: 145px;
  text-align: center;
}

.process-step__icon {
  width: 43px;
  height: 43px;
  display: grid;
  place-items: center;
  border: 1px solid rgba(213, 255, 50, 0.35);
  border-radius: 50%;
  background: #171717;
  color: var(--process-accent);
  box-shadow: 0 0 20px rgba(213, 255, 50, 0.07);
  transition:
    background 0.3s ease,
    color 0.3s ease,
    transform 0.3s ease;
}

.process-step__icon svg {
  width: 19px;
  height: 19px;
}

.process-step:hover .process-step__icon {
  background: var(--process-accent);
  color: var(--process-bg);
  transform: scale(1.1);
}

.process-step__text {
  margin-top: 9px;
}

.process-step__number {
  display: block;
  margin-bottom: 4px;
  color: var(--process-accent);
  font-size: 9px;
  font-weight: 800;
  letter-spacing: 1px;
}

.process-step h3 {
  margin: 0;
  color: var(--process-text);
  font-size: 11px;
  font-weight: 700;
}

.process-step p {
  margin: 5px 0 0;
  color: var(--process-muted);
  font-size: 10px;
}

/* Positionnement orbital */

.process-step--one {
  top: 0;
  left: 50%;
  transform: translateX(-50%);
}

.process-step--two {
  top: 50%;
  right: -2%;
  transform: translateY(-50%);
}

.process-step--three {
  bottom: 0;
  left: 50%;
  transform: translateX(-50%);
}

.process-step--four {
  top: 50%;
  left: -2%;
  transform: translateY(-50%);
}

/* ========================================
   RESPONSIVE
======================================== */

@media (max-width: 900px) {
  .process-section {
    padding: 85px 35px;
  }

  .process-container {
    gap: 35px;
    grid-template-columns: 0.85fr 1.15fr;
  }

  .process-title {
    font-size: clamp(35px, 5vw, 48px);
  }

  .process-visual {
    max-width: 390px;
  }

  .process-step {
    width: 125px;
  }
}

@media (max-width: 650px) {
  .process-section {
    min-height: auto;
    padding: 85px 22px;
  }

  .process-container {
    grid-template-columns: 1fr;
    gap: 65px;
  }

  .process-intro {
    max-width: 500px;
  }

  .process-eyebrow {
    margin-bottom: 28px;
  }

  .process-title {
    font-size: clamp(39px, 10vw, 52px);
  }

  .process-description {
    margin-top: 20px;
  }

  .process-visual {
    width: min(100%, 420px);
  }
}

@media (max-width: 420px) {
  .process-section {
    padding-right: 18px;
    padding-left: 18px;
  }

  .process-visual {
    transform: scale(0.92);
    transform-origin: center;
    margin-top: -10px;
    margin-bottom: -10px;
  }

  .process-step {
    width: 115px;
  }

  .process-step h3 {
    font-size: 10px;
  }

  .process-step p {
    font-size: 9px;
  }
}

/* ========================================
   TESTIMONIALS
======================================== */

.testimonials-section {
  --testimonial-bg: var(--black, #080a08);
  --testimonial-card: var(--panel, #171717);
  --testimonial-accent: var(--lime, #d5ff32);
  --testimonial-text: var(--white, #f7f7f7);
  --testimonial-muted: var(--muted, #aaa);

  position: relative;
  overflow: hidden;
  padding: clamp(85px, 10vw, 130px) 24px;
  background: var(--testimonial-bg);
  color: var(--testimonial-text);
  font-family: inherit;
}

.testimonials-section::before {
  content: "";
  position: absolute;
  top: 5%;
  left: 50%;
  width: 550px;
  height: 350px;
  transform: translateX(-50%);
  border-radius: 50%;
  background: var(--testimonial-accent);
  opacity: 0.035;
  filter: blur(130px);
  pointer-events: none;
}

.testimonials-container {
  position: relative;
  z-index: 1;
  width: 100%;
  max-width: 950px;
  margin: 0 auto;
}

/* En-tête */

.testimonials-header {
  max-width: 650px;
  margin: 0 auto;
  text-align: center;
}

.testimonials-eyebrow {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
  margin: 0 0 20px;
  color: var(--testimonial-accent);
  font-size: 10px;
  font-weight: 800;
  letter-spacing: 2px;
}

.testimonials-eyebrow span {
  width: 22px;
  height: 1px;
  background: var(--testimonial-accent);
}

.testimonials-title {
  margin: 0;
  font-size: clamp(34px, 5vw, 55px);
  line-height: 1.12;
  font-weight: 800;
  letter-spacing: -2px;
}

.testimonials-title span {
  display: block;
  color: var(--testimonial-accent);
}

.testimonials-subtitle {
  max-width: 510px;
  margin: 17px auto 0;
  color: var(--testimonial-muted);
  font-size: 13px;
  line-height: 1.8;
}

/* Profils */

.testimonials-people {
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: clamp(35px, 9vw, 105px);
  min-height: 145px;
  margin: 15px auto 0;
}

.testimonials-people::before {
  content: "";
  position: absolute;
  top: 13px;
  left: 50%;
  width: min(580px, 85%);
  height: 125px;
  transform: translateX(-50%);
  border: 1px solid rgba(213, 255, 50, 0.13);
  border-bottom: 0;
  border-radius: 300px 300px 0 0;
  pointer-events: none;
}

.testimonial-person {
  position: relative;
  z-index: 1;
  width: 62px;
  height: 62px;
  flex: 0 0 62px;
  padding: 4px;
  border: 1px solid rgba(255, 255, 255, 0.13);
  border-radius: 50%;
  background: #202020;
  cursor: pointer;
  transition:
    transform 0.3s ease,
    border-color 0.3s ease,
    box-shadow 0.3s ease;
}

.testimonial-person:nth-child(1) {
  transform: translateY(14px);
}

.testimonial-person:nth-child(2) {
  transform: translateY(-5px);
}

.testimonial-person:nth-child(3) {
  transform: translateY(14px);
}

.testimonial-person:hover {
  transform: translateY(-5px) scale(1.06);
  border-color: var(--testimonial-accent);
}

.testimonial-person[aria-pressed="true"] {
  width: 82px;
  height: 82px;
  flex-basis: 82px;
  padding: 5px;
  border: 2px solid var(--testimonial-accent);
  box-shadow: 0 0 0 7px rgba(213, 255, 50, 0.09);
  transform: translateY(-2px);
}

.testimonial-avatar {
  display: grid;
  place-items: center;
  width: 100%;
  height: 100%;
  border-radius: 50%;
  background: linear-gradient(145deg, #30352a, #151815);
  color: var(--testimonial-accent);
  font-size: 14px;
  font-weight: 800;
}

/* Carte */

.testimonial-card {
  position: relative;
  max-width: 720px;
  min-height: 270px;
  margin: 5px auto 0;
  padding: 35px clamp(25px, 6vw, 65px) 25px;
  border: 1px solid rgba(255, 255, 255, 0.08);
  border-radius: 18px;
  background:
    linear-gradient(145deg, rgba(213, 255, 50, 0.035), transparent 55%),
    var(--testimonial-card);
  box-shadow: 0 20px 70px rgba(0, 0, 0, 0.2);
}

.testimonial-card__top {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.testimonial-quote-icon {
  color: var(--testimonial-accent);
  font-family: Georgia, serif;
  font-size: 65px;
  line-height: 0.7;
  opacity: 0.8;
}

.testimonial-rating {
  color: var(--testimonial-accent);
  font-size: 13px;
  letter-spacing: 3px;
}

.testimonial-content {
  max-width: 570px;
  margin: 10px auto 30px;
  text-align: center;
}

.testimonial-name {
  margin: 0;
  color: var(--testimonial-accent);
  font-size: 21px;
  font-weight: 800;
}

.testimonial-role {
  margin: 7px 0 20px;
  color: var(--testimonial-muted);
  font-size: 11px;
}

.testimonial-quote {
  margin: 0;
  color: #c3c3c3;
  font-size: 13px;
  line-height: 1.9;
}

/* Contrôles */

.testimonial-card__bottom {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.testimonial-counter {
  color: var(--testimonial-accent);
  font-size: 11px;
  font-weight: 800;
  letter-spacing: 1px;
}

.testimonial-counter i {
  color: var(--testimonial-muted);
  font-style: normal;
  font-weight: 500;
}

.testimonial-controls {
  display: flex;
  gap: 9px;
}

.testimonial-arrow {
  display: grid;
  place-items: center;
  width: 36px;
  height: 36px;
  border: 1px solid rgba(213, 255, 50, 0.35);
  border-radius: 50%;
  background: transparent;
  color: var(--testimonial-accent);
  cursor: pointer;
  transition:
    color 0.25s ease,
    background 0.25s ease,
    transform 0.25s ease;
}

.testimonial-arrow svg {
  width: 17px;
  height: 17px;
}

.testimonial-arrow:hover {
  background: var(--testimonial-accent);
  color: var(--testimonial-bg);
  transform: scale(1.07);
}

/* Bas de section */

.testimonials-note {
  margin: 27px 0 0;
  color: var(--testimonial-muted);
  font-size: 11px;
  text-align: center;
}

.testimonials-note a {
  margin-left: 5px;
  color: var(--testimonial-accent);
  font-weight: 700;
  text-decoration: none;
}

/* Responsive */

@media (max-width: 600px) {
  .testimonials-section {
    padding: 80px 18px;
  }

  .testimonials-title {
    font-size: clamp(32px, 8vw, 43px);
    letter-spacing: -1.5px;
  }

  .testimonials-people {
    gap: clamp(22px, 8vw, 45px);
    min-height: 125px;
    margin-top: 20px;
  }

  .testimonials-people::before {
    width: 95%;
    height: 105px;
  }

  .testimonial-person {
    width: 49px;
    height: 49px;
    flex-basis: 49px;
  }

  .testimonial-person[aria-pressed="true"] {
    width: 68px;
    height: 68px;
    flex-basis: 68px;
  }

  .testimonial-card {
    min-height: 290px;
    margin-top: 5px;
    padding: 27px 21px 22px;
  }

  .testimonial-name {
    font-size: 19px;
  }

  .testimonial-quote {
    font-size: 12px;
  }

  .testimonials-note {
    max-width: 300px;
    margin: 24px auto 0;
    line-height: 1.8;
  }

  .testimonials-note a {
    display: inline-block;
  }
}

@media (max-width: 360px) {
  .testimonials-people {
    gap: 18px;
  }

  .testimonial-person {
    width: 44px;
    height: 44px;
    flex-basis: 44px;
  }

  .testimonial-person[aria-pressed="true"] {
    width: 62px;
    height: 62px;
    flex-basis: 62px;
  }
}

/* Accessibilité */

@media (prefers-reduced-motion: reduce) {
  .testimonial-person,
  .testimonial-arrow {
    transition: none;
  }
}

/* ========================================
   PROJECTS — PROJETS RÉCENTS
======================================== */

.projects-section {
  --projects-bg: var(--black, #080a08);
  --projects-surface: var(--panel, #171717);
  --projects-accent: var(--lime, #d5ff32);
  --projects-text: var(--white, #f7f7f7);
  --projects-muted: var(--muted, #aaa);

  position: relative;
  overflow: hidden;
  padding: clamp(85px, 10vw, 140px) clamp(22px, 7vw, 100px);
  background: var(--projects-bg);
  color: var(--projects-text);
  font-family: inherit;
}

.projects-container {
  width: 100%;
  max-width: 1180px;
  margin: 0 auto;
}

/* En-tête */

.projects-header {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  gap: 40px;
  margin-bottom: 55px;
}

.projects-heading {
  flex: 1;
}

.projects-eyebrow {
  display: flex;
  align-items: center;
  gap: 11px;
  margin: 0 0 22px;
  color: var(--projects-accent);
  font-size: 10px;
  font-weight: 800;
  letter-spacing: 2px;
}

.projects-eyebrow span {
  width: 25px;
  height: 1px;
  background: var(--projects-accent);
}

.projects-title {
  margin: 0;
  font-size: clamp(38px, 6vw, 70px);
  line-height: 0.98;
  font-weight: 900;
  letter-spacing: -3px;
}

.projects-title span {
  color: var(--projects-accent);
}

.projects-intro {
  max-width: 340px;
  margin: 0 0 5px;
  color: var(--projects-muted);
  font-size: 13px;
  line-height: 1.9;
}

/* Projet vedette */

.featured-project {
  display: grid;
  grid-template-columns: 1.12fr 0.88fr;
  min-height: 390px;
  overflow: hidden;
  border: 1px solid rgba(255, 255, 255, 0.08);
  border-radius: 18px;
  background: var(--projects-surface);
  box-shadow: 0 20px 65px rgba(0, 0, 0, 0.18);
}

.featured-project__visual,
.project-card__visual {
  position: relative;
  display: block;
  overflow: hidden;
  min-width: 0;
  background: #20231c;
  text-decoration: none;
}

.featured-project__visual {
  min-height: 390px;
}

.featured-project__visual img,
.project-card__visual img {
  display: block;
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.65s cubic-bezier(0.2, 0.7, 0.2, 1);
}

.featured-project__visual:hover img,
.project-card__visual:hover img {
  transform: scale(1.045);
}

.featured-project__visual::after,
.project-card__visual::after {
  content: "";
  position: absolute;
  inset: 0;
  background: linear-gradient(
    180deg,
    rgba(0, 0, 0, 0.25),
    transparent 35%,
    rgba(0, 0, 0, 0.2)
  );
  pointer-events: none;
}

.project-visual-label {
  position: absolute;
  z-index: 1;
  top: 20px;
  left: 20px;
  display: inline-flex;
  align-items: center;
  gap: 9px;
  padding: 9px 12px;
  border: 1px solid rgba(255, 255, 255, 0.2);
  border-radius: 30px;
  background: rgba(8, 10, 8, 0.75);
  color: var(--projects-text);
  font-size: 9px;
  font-weight: 800;
  letter-spacing: 1px;
  backdrop-filter: blur(10px);
}

.project-status-dot {
  width: 7px;
  height: 7px;
  border-radius: 50%;
  background: var(--projects-accent);
  box-shadow: 0 0 10px rgba(213, 255, 50, 0.6);
}

.project-visual-arrow {
  position: absolute;
  z-index: 1;
  right: 20px;
  bottom: 20px;
  display: grid;
  place-items: center;
  width: 42px;
  height: 42px;
  border: 1px solid rgba(255, 255, 255, 0.35);
  border-radius: 50%;
  background: rgba(8, 10, 8, 0.7);
  color: var(--projects-accent);
  font-size: 20px;
  transition:
    background 0.25s ease,
    color 0.25s ease,
    transform 0.25s ease;
}

.featured-project__visual:hover .project-visual-arrow,
.project-card__visual:hover .project-visual-arrow {
  transform: rotate(45deg);
  background: var(--projects-accent);
  color: var(--projects-bg);
}

/* Contenu du projet vedette */

.featured-project__content {
  display: flex;
  flex-direction: column;
  justify-content: center;
  padding: clamp(25px, 4vw, 48px);
}

.project-meta {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 15px;
  margin-bottom: 25px;
}

.project-category {
  color: var(--projects-accent);
  font-size: 9px;
  font-weight: 800;
  letter-spacing: 1.5px;
}

.project-number {
  color: #777;
  font-size: 10px;
  font-weight: 600;
  letter-spacing: 1px;
}

.featured-project__title {
  margin: 0;
  font-size: clamp(25px, 3vw, 36px);
  line-height: 1.2;
  font-weight: 800;
  letter-spacing: -1.2px;
}

.featured-project__title span {
  display: block;
  color: var(--projects-accent);
}

.featured-project__description {
  margin: 18px 0 22px;
  color: var(--projects-muted);
  font-size: 12px;
  line-height: 1.9;
}

/* Technologies */

.project-technologies {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.project-technologies span {
  padding: 7px 10px;
  border: 1px solid rgba(255, 255, 255, 0.1);
  border-radius: 5px;
  color: #bcbcbc;
  font-size: 9px;
  font-weight: 600;
}

/* Pied du projet vedette */

.featured-project__footer {
  display: flex;
  align-items: center;
  justify-content: space-between;
  flex-wrap: wrap;
  gap: 15px;
  margin-top: 30px;
  padding-top: 20px;
  border-top: 1px solid rgba(255, 255, 255, 0.1);
}

.project-type {
  color: #777;
  font-size: 10px;
}

.project-link {
  display: inline-flex;
  align-items: center;
  gap: 10px;
  color: var(--projects-accent);
  font-size: 11px;
  font-weight: 800;
  text-decoration: none;
  transition: gap 0.25s ease;
}

.project-link:hover {
  gap: 16px;
}

.project-link span {
  font-size: 16px;
}

/* Deux projets secondaires */

.projects-secondary {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 25px;
  margin-top: 25px;
}

.project-card {
  overflow: hidden;
  border: 1px solid rgba(255, 255, 255, 0.08);
  border-radius: 15px;
  background: var(--projects-surface);
}

.project-card__visual {
  aspect-ratio: 16 / 9;
}

.project-card__content {
  padding: 25px;
}

.project-card .project-meta {
  margin-bottom: 17px;
}

.project-card__title {
  margin: 0;
  font-size: 23px;
  font-weight: 800;
  letter-spacing: -0.7px;
}

.project-card__description {
  min-height: 68px;
  margin: 12px 0 20px;
  color: var(--projects-muted);
  font-size: 12px;
  line-height: 1.8;
}

.project-card .project-technologies {
  margin-bottom: 22px;
}

.project-card .project-link {
  padding-top: 18px;
  border-top: 1px solid rgba(255, 255, 255, 0.1);
}

/* Bas de section */

.projects-bottom {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 25px;
  margin-top: 45px;
  padding-top: 25px;
  border-top: 1px solid rgba(255, 255, 255, 0.1);
}

.projects-bottom p {
  margin: 0;
  color: var(--projects-muted);
  font-size: 11px;
  line-height: 1.7;
}

.projects-contact-link {
  display: inline-flex;
  align-items: center;
  gap: 12px;
  color: var(--projects-text);
  font-size: 11px;
  text-decoration: none;
}

.projects-contact-link span {
  color: var(--projects-accent);
  font-weight: 800;
}

/* ========================================
   RESPONSIVE
======================================== */

@media (max-width: 850px) {
  .projects-header {
    align-items: flex-start;
    flex-direction: column;
    gap: 20px;
  }

  .projects-intro {
    max-width: 520px;
  }

  .featured-project {
    grid-template-columns: 1fr;
  }

  .featured-project__visual {
    min-height: 0;
    aspect-ratio: 16 / 9;
  }

  .featured-project__content {
    padding: 30px;
  }
}

@media (max-width: 600px) {
  .projects-section {
    padding: 80px 18px;
  }

  .projects-header {
    margin-bottom: 35px;
  }

  .projects-title {
    font-size: clamp(38px, 11vw, 55px);
    letter-spacing: -2px;
  }

  .projects-intro {
    font-size: 12px;
  }

  .featured-project {
    border-radius: 13px;
  }

  .featured-project__visual {
    aspect-ratio: 4 / 3;
  }

  .featured-project__content {
    padding: 23px 20px;
  }

  .featured-project__title {
    font-size: 27px;
  }

  .featured-project__description {
    font-size: 12px;
  }

  .featured-project__footer {
    align-items: flex-start;
    flex-direction: column;
  }

  .projects-secondary {
    grid-template-columns: 1fr;
    gap: 18px;
    margin-top: 18px;
  }

  .project-card__content {
    padding: 22px 20px;
  }

  .project-card__description {
    min-height: 0;
  }

  .projects-bottom {
    align-items: flex-start;
    flex-direction: column;
    gap: 15px;
    margin-top: 30px;
  }
}

/* Accessibilité */

@media (prefers-reduced-motion: reduce) {
  .featured-project__visual img,
  .project-card__visual img,
  .project-visual-arrow,
  .project-link {
    transition: none;
  }
}

/* ========================================
   FOOTER
======================================== */

.portfolio-footer {
  --footer-bg: #080a08;
  --footer-panel: #171717;
  --footer-accent: #d5ff32;
  --footer-text: #f7f7f7;
  --footer-muted: #929292;

  position: relative;
  padding: 65px clamp(25px, 8vw, 120px) 25px;
  background: var(--footer-bg);
  color: var(--footer-text);
  font-family: inherit;
}

.footer-container {
  display: grid;
  grid-template-columns: 1.5fr 1fr 0.85fr 1fr;
  gap: clamp(30px, 5vw, 80px);
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  padding-bottom: 65px;
}

/* Présentation */

.footer-brand {
  max-width: 300px;
}

.footer-logo {
  display: inline-block;
  margin-bottom: 20px;
  color: var(--footer-text);
  font-size: 25px;
  font-weight: 900;
  letter-spacing: -1.5px;
  text-decoration: none;
}

.footer-logo span {
  color: var(--footer-accent);
}

.footer-description {
  margin: 0;
  color: var(--footer-muted);
  font-size: 12px;
  line-height: 1.9;
}

.footer-location {
  display: flex;
  align-items: center;
  gap: 9px;
  margin: 22px 0 0;
  color: #777;
  font-size: 11px;
}

.footer-location svg {
  width: 15px;
  height: 15px;
  color: var(--footer-accent);
  flex-shrink: 0;
}

/* Colonnes */

.footer-column {
  display: flex;
  flex-direction: column;
}

.footer-heading {
  margin: 4px 0 25px;
  color: #777;
  font-size: 10px;
  font-weight: 800;
  letter-spacing: 1.5px;
}

.footer-links {
  display: flex;
  flex-direction: column;
  gap: 17px;
  margin: 0;
  padding: 0;
  list-style: none;
}

.footer-links a,
.footer-links li span {
  color: var(--footer-muted);
  font-size: 12px;
  line-height: 1.5;
  text-decoration: none;
  transition: color 0.25s ease;
}

.footer-links a:hover {
  color: var(--footer-accent);
}

.footer-links li span {
  display: inline-block;
}

/* Bas du footer */

.footer-bottom {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 25px;
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  padding-top: 25px;
  border-top: 1px solid rgba(255, 255, 255, 0.16);
}

.footer-copyright {
  margin: 0;
  color: #777;
  font-size: 10px;
  line-height: 1.7;
}

/* Réseaux sociaux */

.footer-socials {
  display: flex;
  align-items: center;
  gap: 19px;
}

.footer-socials a {
  display: grid;
  place-items: center;
  width: 17px;
  height: 20px;
  color: #777;
  transition:
    color 0.25s ease,
    transform 0.25s ease;
}

.footer-socials a:hover {
  color: var(--footer-accent);
  transform: translateY(-3px);
}

.footer-socials svg {
  width: 16px;
  height: 16px;
}

/* ========================================
   RESPONSIVE
======================================== */

@media (max-width: 850px) {
  .footer-container {
    grid-template-columns: 1.3fr 1fr;
    gap: 45px 55px;
  }

  .footer-brand {
    max-width: 350px;
  }
}

@media (max-width: 520px) {
  .portfolio-footer {
    padding: 55px 23px 22px;
  }

  .footer-container {
    grid-template-columns: 1fr 1fr;
    gap: 40px 25px;
    padding-bottom: 45px;
  }

  .footer-brand {
    grid-column: 1 / -1;
    max-width: 100%;
  }

  .footer-description {
    max-width: 340px;
  }

  .footer-heading {
    margin-bottom: 19px;
  }

  .footer-links {
    gap: 14px;
  }

  .footer-links a,
  .footer-links li span {
    font-size: 11px;
  }

  .footer-bottom {
    align-items: flex-start;
    flex-direction: column;
    gap: 20px;
  }

  .footer-socials {
    gap: 22px;
  }
}

@media (prefers-reduced-motion: reduce) {
  .footer-links a,
  .footer-socials a {
    transition: none;
  }
}

/* Accessibilité */

@media (prefers-reduced-motion: reduce) {
  .process-link,
  .process-link span,
  .process-step__icon {
    transition: none;
  }
}

/* Accessibilité */

@media (prefers-reduced-motion: reduce) {
  .pricing-card,
  .pricing-button,
  .pricing-button span {
    transition: none;
  }

  .pricing-card:hover {
    transform: none;
  }
}

/* =========================================================
   5. RESPONSIVE — TABLETTE
========================================================= */

@media (max-width: 900px) {
  .hero__portrait {
    width: 82%;
    object-position: 55% 18%;
  }

  .hero__intro {
    left: 6%;
  }

  .hero__description {
    left: 6%;
  }

  .hero__stats {
    right: 5%;
    width: 49%;
    gap: 18px;
  }

  .about__left {
    padding-left: 6%;
  }

  .about__content {
    grid-template-columns: 50% 50%;
  }

  .about__title {
    font-size: clamp(39px, 5.5vw, 56px);
  }

  .about-stat {
    min-height: 66px;
    gap: 10px;
  }

  .about-stat__number {
    min-width: 78px;
  }
}

/* =========================================================
   6. RESPONSIVE — MOBILE
========================================================= */

@media (max-width: 760px) {
  .services-section {
    min-height: auto;
    padding: 26px 20px 32px;
    gap: 34px;
  }

  .services-intro {
    align-items: flex-start;
    flex-direction: column;
    margin: 12px 0 0;
  }

  .services-title {
    font-size: clamp(43px, 13vw, 72px);
  }

  .intro-action {
    margin-top: 2px;
  }

  .cards-stage {
    position: relative;
    height: auto;
    display: grid;
    gap: 18px;
  }

  .service-card {
    position: relative;
    inset: auto;
    left: auto;
    width: 100%;
    height: 370px;
    transform: none !important;
  }

  .card-title {
    font-size: 21px;
  }

  .card-index {
    font-size: 32px;
  }

  .card-content {
    padding: 22px;
  }

  .card-description {
    font-size: 14px;
  }

  .card-services li {
    font-size: 11px;
  }

  .services-bottom {
    margin-top: 0;
  }

  .services-nav .nav-center {
    display: none;
  }
}

@media (max-width: 650px) {
  html {
    scroll-snap-type: y proximity;
  }

  .page-section {
    height: auto;
    min-height: 100svh;
  }

  /* HERO MOBILE */

  .hero {
    min-height: 100svh;
  }

  .hero__portrait {
    width: 100%;
    height: 78%;
    object-position: center 15%;
  }

  .hero::before {
    background:
      linear-gradient(90deg, rgba(8, 10, 8, 0.75), rgba(8, 10, 8, 0.08) 100%),
      linear-gradient(
        0deg,
        var(--black) 7%,
        rgba(8, 10, 8, 0.8) 28%,
        transparent 78%
      );
  }

  .hero__intro {
    top: 29%;
    left: 7%;
  }

  .hero__title {
    font-size: clamp(48px, 11vw, 68px);
  }

  .hero__toolbar {
    top: 4%;
    right: 5%;
    transform: scale(0.88);
    transform-origin: top right;
  }

  .hero__description {
    bottom: 17%;
    left: 7%;
    max-width: 190px;
    font-size: 9px;
  }

  .hero__stats {
    right: 7%;
    bottom: 5%;
    left: 7%;
    width: 86%;
    gap: 12px;
  }

  .hero-stat__number {
    font-size: clamp(20px, 5vw, 28px);
  }

  .hero-stat__label {
    font-size: 8px;
  }

  /* ABOUT MOBILE */

  .about {
    min-height: 100svh;
  }

  .about__content {
    display: flex;
    flex-direction: column;
    min-height: 100svh;
    height: auto;
  }

  .about__left {
    position: relative;
    z-index: 2;
    order: 1;
    width: 100%;
    max-width: none;
    padding: 100px 7% 22px;
  }

  .about__right {
    order: 2;
    width: 100%;
    min-height: 43svh;
    flex: 1 0 43svh;
  }

  .about__portrait {
    object-position: center 32%;
  }

  .about__right::before {
    background: linear-gradient(
      0deg,
      var(--panel) 0%,
      transparent 30%,
      transparent 85%,
      var(--panel) 100%
    );
  }

  .about__eyebrow {
    font-size: 19px;
  }

  .about__title {
    font-size: clamp(38px, 9vw, 54px);
    margin-bottom: 14px;
  }

  .about__description {
    max-width: 100%;
    font-size: 12px;
    line-height: 1.6;
  }

  .about__stats {
    margin-top: 14px;
  }

  .about-stat {
    min-height: 48px;
  }

  .about-stat__number {
    min-width: 72px;
    font-size: 24px;
  }

  .about-stat__label {
    font-size: 10px;
  }

  .about__badge {
    width: 105px;
    height: 105px;
    top: -37px;
  }

  .about__badge-inner {
    width: 57px;
    height: 57px;
    font-size: 24px;
  }

  .about__grid {
    top: 25px;
    right: 4%;
    transform: scale(0.7);
    transform-origin: top right;
  }

  .about__decoration--top {
    display: none;
  }

  .about__decoration--bottom {
    right: 10%;
    bottom: 15%;
  }
}

@media (max-width: 390px) {
  .hero__title {
    font-size: 44px;
  }

  .hero__description {
    bottom: 19%;
  }

  .hero__stats {
    gap: 8px;
  }

  .hero-stat__label {
    font-size: 7px;
  }

  .about__left {
    padding-top: 88px;
  }

  .about__description {
    font-size: 11px;
  }

  .about-stat__number {
    min-width: 65px;
    font-size: 22px;
  }

  .about-stat__label {
    font-size: 9px;
  }

  .about__right {
    min-height: 38svh;
    flex-basis: 38svh;
  }
}

/* =========================================================
   7. ACCESSIBILITÉ — RÉDUCTION DES ANIMATIONS
========================================================= */

@media (prefers-reduced-motion: reduce) {
  *,
  *::before,
  *::after {
    scroll-behavior: auto !important;
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
  }
}
'@

Set-Content -Path "src/style.css" -Value $cssOriginal -Encoding UTF8

$jsCode = @'
import { gsap } from "gsap";
import { ScrollTrigger } from "gsap/ScrollTrigger";
import "@fortawesome/fontawesome-free/css/all.min.css";
import "../style.css";

gsap.registerPlugin(ScrollTrigger);

// Compatibilité avec le JavaScript original, qui vérifie window.gsap.
window.gsap = gsap;
window.ScrollTrigger = ScrollTrigger;

document.addEventListener("DOMContentLoaded", () => {
  const reduceMotion = window.matchMedia(
    "(prefers-reduced-motion: reduce)",
  ).matches;

  // Navigation active de la toolbar.
  const toolbarLinks = document.querySelectorAll(".toolbar__item");

  toolbarLinks.forEach((link) => {
    link.addEventListener("click", () => {
      toolbarLinks.forEach((item) => item.classList.remove("active"));
      link.classList.add("active");
    });
  });

  if (reduceMotion || !window.gsap) return;

  gsap.registerPlugin(ScrollTrigger);

  const mm = gsap.matchMedia();

  // ========================================
  // ANIMATION DES CARTES SERVICES
  // ========================================

  const serviceCards = gsap.utils.toArray(".service-card");

  mm.add("(min-width: 761px)", () => {
    gsap.set(serviceCards, {
      xPercent: -50,
      x: 0,
      opacity: 1,
    });

    gsap
      .timeline({
        scrollTrigger: {
          trigger: ".services-section",
          start: "top 70%",
          once: true,
        },
        defaults: {
          duration: 0.65,
          ease: "power3.out",
        },
      })
      .to(
        serviceCards[0],
        {
          x: -380,
        },
        0,
      )
      .to(
        serviceCards[2],
        {
          x: 380,
        },
        0,
      );
  });

  mm.add("(max-width: 760px)", () => {
    gsap.from(serviceCards, {
      y: 35,
      opacity: 0,
      duration: 0.6,
      stagger: 0.15,
      ease: "power2.out",
      scrollTrigger: {
        trigger: ".services-section",
        start: "top 80%",
        once: true,
      },
    });
  });

  // ========================================
  // ANIMATION DES CARTES TARIFS
  // ========================================

  const pricingCards = gsap.utils.toArray(".pricing-card");

  mm.add("(min-width: 761px)", () => {
    gsap.from(pricingCards, {
      y: 45,
      opacity: 0,
      duration: 0.7,
      stagger: 0.15,
      ease: "power3.out",
      scrollTrigger: {
        trigger: ".pricing-section",
        start: "top 75%",
        once: true,
      },
    });
  });

  mm.add("(max-width: 760px)", () => {
    gsap.from(pricingCards, {
      y: 35,
      opacity: 0,
      duration: 0.6,
      stagger: 0.15,
      ease: "power2.out",
      scrollTrigger: {
        trigger: ".pricing-section",
        start: "top 80%",
        once: true,
      },
    });
  });

  // Recalcul des positions après le chargement des images.
  window.addEventListener("load", () => {
    ScrollTrigger.refresh();
  });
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

const testimonialSection = document.querySelector(".testimonials-section");

if (testimonialSection) {
  // Ces contenus sont des exemples à remplacer
  // par de véritables témoignages clients.
  const testimonials = [
    {
      initials: "C1",
      name: "Nom du client 01",
      role: "Client — Projet à préciser",
      quote:
        "Insérez ici un témoignage authentique sur votre collaboration, la qualité du travail réalisé et le résultat obtenu.",
    },
    {
      initials: "C2",
      name: "Nom du client 02",
      role: "Client — Projet à préciser",
      quote:
        "Ajoutez ici le retour d'un autre client. Privilégiez un témoignage concret qui décrit son expérience et les bénéfices du projet.",
    },
    {
      initials: "C3",
      name: "Nom du client 03",
      role: "Client — Projet à préciser",
      quote:
        "Utilisez cet espace pour présenter une troisième expérience réelle et mettre en avant la satisfaction du client.",
    },
  ];

  const people = testimonialSection.querySelectorAll(".testimonial-person");

  const nameElement = testimonialSection.querySelector(".testimonial-name");

  const roleElement = testimonialSection.querySelector(".testimonial-role");

  const quoteElement = testimonialSection.querySelector(".testimonial-quote");

  const counterElement = testimonialSection.querySelector(
    ".testimonial-counter",
  );

  const previousButton = testimonialSection.querySelector(".testimonial-prev");

  const nextButton = testimonialSection.querySelector(".testimonial-next");

  let currentIndex = 0;

  function showTestimonial(index) {
    currentIndex = (index + testimonials.length) % testimonials.length;

    const testimonial = testimonials[currentIndex];

    // Mise à jour du contenu
    nameElement.textContent = testimonial.name;
    roleElement.textContent = testimonial.role;
    quoteElement.textContent = testimonial.quote;

    // Mise à jour du compteur
    counterElement.innerHTML = `
      ${String(currentIndex + 1).padStart(2, "0")}
      <i>/ ${String(testimonials.length).padStart(2, "0")}</i>
    `;

    // Mise à jour des profils actifs
    people.forEach((person, index) => {
      const isActive = index === currentIndex;

      person.setAttribute("aria-pressed", String(isActive));
    });

    // Petite transition du contenu
    if (window.gsap) {
      gsap.fromTo(
        [nameElement, roleElement, quoteElement],
        { opacity: 0, y: 10 },
        {
          opacity: 1,
          y: 0,
          duration: 0.35,
          stagger: 0.06,
          ease: "power2.out",
        },
      );
    }
  }

  // Navigation avec les profils
  people.forEach((person) => {
    person.addEventListener("click", () => {
      const index = Number(person.dataset.testimonial);
      showTestimonial(index);
    });
  });

  // Navigation avec les flèches
  previousButton.addEventListener("click", () => {
    showTestimonial(currentIndex - 1);
  });

  nextButton.addEventListener("click", () => {
    showTestimonial(currentIndex + 1);
  });

  // Affichage initial
  showTestimonial(0);

  // Animation d'apparition de la section
  if (window.gsap && window.ScrollTrigger) {
    gsap.from(".testimonials-header", {
      opacity: 0,
      y: 25,
      duration: 0.7,
      ease: "power3.out",
      scrollTrigger: {
        trigger: testimonialSection,
        start: "top 80%",
        once: true,
      },
    });

    gsap.from(".testimonials-card", {
      opacity: 0,
      y: 30,
      duration: 0.7,
      ease: "power3.out",
      scrollTrigger: {
        trigger: testimonialSection,
        start: "top 75%",
        once: true,
      },
    });
  }
}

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
});
'@

Set-Content -Path "src/js/main.js" -Value $jsCode -Encoding UTF8

$viteConfig = @'
import { defineConfig } from "vite";
import tailwindcss from "@tailwindcss/vite";

export default defineConfig({
  plugins: [tailwindcss()],
});
'@

Set-Content -Path "vite.config.js" -Value $viteConfig -Encoding UTF8

Write-Host ""
Write-Host "Portfolio installé dans la structure Vite." -ForegroundColor Green
Write-Host "Fichiers créés : index.html, src/style.css, src/js/main.js, vite.config.js"
Write-Host "Les images personnelles restent à placer dans public/assets/."
Write-Host ""
