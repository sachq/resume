// === Font Awesome icon helpers (direct Unicode) ===
#let fa-solid(codepoint, size: 8pt) = text(font: "Font Awesome 6 Free Solid", size: size, codepoint)
#let fa-brands(codepoint, size: 8pt) = text(font: "Font Awesome 6 Brands", size: size, codepoint)

// === Colors & Fonts ===
#let accent = rgb("#000000")
#let heading-font = "EB Garamond"
#let heading-weight = "regular"
#let heading-stroke = 0.35pt + accent

// === Page & Text Setup ===
#set page(
  paper: "us-letter",
  margin: (top: 0.4in, bottom: 0.4in, left: 0.5in, right: 0.5in),
  numbering: none,
)
#set text(font: "Avenir Next", size: 9.25pt, lang: "en", ligatures: false, tracking: 0.15pt)
#set par(leading: 0.6em, justify: true)
#show link: set text(fill: black)

// === Helper Functions ===
#let section-heading(title) = {
  v(0.22em)
  text(font: heading-font, weight: heading-weight, size: 14pt, fill: accent, stroke: 0.55pt + accent, title)
  v(0.08em)
}

#let job-entry(title, company, location, dates) = {
  text(font: heading-font, weight: "bold", size: 10.5pt, fill: accent, title)
  v(-0.5em)
  grid(
    columns: (1fr, auto),
    text(size: 10pt, fill: rgb("#000000"), style: "italic", company + " - " + location),
    text(font: heading-font, weight: "bold", size: 10pt, fill: rgb("#000000"), dates),
  )
  v(0.2em)
}

#let contact-item(icon, body) = box(inset: (y: 1pt))[#icon #body]

// === Header ===
#align(center)[
  #text(font: heading-font, weight: heading-weight, size: 24pt, fill: accent, stroke: heading-stroke)[Sachin George Thomas]
  #v(-0.85em)
  #text(size: 9.5pt)[
    #contact-item(fa-solid("\u{f0e0}"), link("mailto:sachq1@gmail.com")[sachq1\@gmail.com])
    #h(8pt)
    #contact-item(fa-solid("\u{f095}"), link("tel:+12489188263")[(248) 918-8263])
    #h(8pt)
    #contact-item(fa-brands("\u{f08c}"), link("https://linkedin.com/in/sachq")[linkedin.com/in/sachq])
    #h(8pt)
    #contact-item(fa-brands("\u{f09b}"), link("https://github.com/sachq")[github.com/sachq])
    #h(8pt)
    #contact-item(fa-solid("\u{f015}"), [Troy, MI])
  ]
]

// === Summary ===
#section-heading("Summary")

#text(size: 9.25pt)[
  Full-Stack Engineer with 10+ years taking distributed systems from architecture to production. Specialize in system design and event-driven microservices, with recent depth in Azure-native delivery: Entra ID authentication, Container Apps and Jobs, and Azure Pipelines. Equally at home across backend, frontend, and DevOps.
]

// === Technical Skills ===
#section-heading("Technical Skills")

#text(size: 9.25pt)[
  *Languages:* JavaScript (ES6+), TypeScript, Python, Dart, Go \
  *Frameworks & Libraries:* Angular, React.js, Redux, Node.js, Express.js, Next.js, Flutter, FastAPI, Flask, TypeORM, Sequelize \
  *Databases:* PostgreSQL, MSSQL, MySQL, MongoDB, Redis \
  *Cloud & DevOps:* Azure (Entra ID, Container Apps, Container Jobs, Azure Pipelines), AWS, Google Cloud, Docker, Devcontainers, Jenkins, Git, GitHub Actions, GitLab CI/CD, NGINX, Datadog, Linux \
  *Testing:* Jest, Mocha, Cypress, Playwright \
  *Architecture:* RESTful APIs, GraphQL, Microservices, MVC, MVVM, SOLID Principles \
  *Tools & Design:* Pandas, Webpack, Postman, Figma, Adobe XD, Balsamiq \
  *AI-Assisted Development:* Claude Code, Cursor
]

// === Professional Experience ===
#section-heading("Professional Experience")

#job-entry(
  "Sr. Full-Stack Engineer",
  "Latcha and Associates Inc.",
  "Farmington Hills, MI",
  "[Dec 2020 - Present]",
)

#set list(marker: [•], body-indent: 0.3em, spacing: 0.75em)

- *OEM Marketing Platform:* Architected the core distributed-system logic (service boundaries, event-driven messaging, data flows) for an enterprise-grade marketing platform serving a major automotive OEM, working directly with the client and IT/DevOps teams to deliver it end-to-end across three environments. Secured it with Azure Entra ID (SSO/2FA, RBAC), ran services as Azure Container Apps with scheduled Container Jobs, and set up trunk-based CI/CD via Azure Pipelines. Authored SDLC policies and system-design docs in Confluence to SOC 2 standards, and built a custom Direct Mail interface integrating XMPie (VDP) through its API. Tech: NestJS, NATS, Prisma, Redis, MySQL, Azure.
- *QR Code Tracking:* Replaced a legacy PHP QR system with a managed, self-service app for generating branded QR labels and measuring engagement via custom redirect analytics, bringing roughly 90% of QR creation in-app and removing reliance on a third-party generator. Leveraged AI-assisted development with Claude Code to accelerate delivery and improve code quality. Tech: Next.js, better-auth, Drizzle ORM, Google Analytics.
- *Marketing IQ Platform:* Optimized Volkswagen's MIQ platform, processing close to 1 million customer records daily across bulk operations, event-based processing, and real-time Car-Net telemetry. Eliminated frequent peak-load database timeouts by correctly configuring SQL connection pooling and cut processing time with Gzip-compressed delivery; reconciled vendor data discrepancies with Pandas and revamped the Angular frontend for a smoother experience. Tech: Node.js, Angular, XMPie, Pandas, SQL.

#v(0.15em)

#job-entry(
  "Software Engineer",
  "CrowdANALYTIX",
  "Bangalore, India",
  "[Oct 2015 - Dec 2020]",
)

- *Belongings Check:* Built a care-center check-in app that cut patient wait times; prototyped as an Angular PWA with WebRTC, then shipped a native Flutter app (iOS/Android) after cross-browser issues. Tech: Angular, React, Flutter.
- *dataX Platform:* Built a responsive interface for ML workflows with bulk image processing and real-time analytics, backed by REST APIs and Pandas-based data cleaning and analysis. Tech: Angular, Node.js, MongoDB, Pandas.
- *dataX Sync:* Built a validated interface for GS1 certification workflows, integrating Stripe payments and processing thousands of product certifications. Tech: Angular, Stripe.
- *Catalog Repository:* Architected a backend querying 10M+ Walmart product records in sub-second time for a highly available catalog search. Tech: Node.js, Express.js, Redis, MongoDB, GCloud.

// === Education ===
#section-heading("Education")

*B.Tech, Information Technology*, Karunya University, India, 2008-2013
