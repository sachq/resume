// === Font Awesome icon helpers (direct Unicode) ===
#let fa-solid(codepoint, size: 8pt) = text(font: "Font Awesome 6 Free Solid", size: size, codepoint)
#let fa-brands(codepoint, size: 8pt) = text(font: "Font Awesome 6 Brands", size: size, codepoint)

// === Colors ===
#let accent = rgb("#2b2b2b")
#let sidebar-bg = rgb("#f5f5f5")

// === Page & Text Setup ===
#set page(
  paper: "us-letter",
  margin: (top: 0.3in, bottom: 0.3in, left: 0.3in, right: 0.3in),
  numbering: none,
)
#set text(font: "EB Garamond", size: 10pt, lang: "en", ligatures: false, tracking: 0.15pt)
#set par(leading: 0.65em, justify: true)
#show link: set text(fill: black)

// === Helper Functions ===
#let section-heading(title) = {
  v(0.35em)
  text(weight: "bold", size: 12pt, fill: accent, title)
  v(-0.85em)
  line(length: 100%, stroke: 0.5pt + rgb("#888888"))
  v(0.15em)
}

#let sidebar-heading(title) = {
  v(0.35em)
  text(weight: "bold", size: 11pt, fill: accent, title)
  v(-0.85em)
  line(length: 100%, stroke: 0.5pt + rgb("#888888"))
  v(0.15em)
}

#let job-entry(title, company, location, dates) = {
  text(weight: "bold", size: 10.5pt, title)
  v(-0.5em)
  grid(
    columns: (1fr, auto),
    text(size: 10pt, fill: rgb("#4a4a4a"), style: "italic", company + " - " + location),
    text(weight: "bold", size: 10pt, fill: rgb("#4a4a4a"), dates),
  )
  v(0.2em)
}

#let contact-item(icon, body) = box(inset: (y: 1pt))[#icon #body]

#let skill-category(label, items) = {
  text(weight: "bold", size: 9.5pt, label)
  linebreak()
  text(size: 9pt, items)
  v(0.4em)
}

// === Full-Width Header ===
#align(center)[
  #text(weight: "bold", size: 24pt, fill: accent)[Sachin George Thomas]
  #v(-0.15em)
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

#v(0.15em)

// === Two-Column Layout ===
#grid(
  columns: (2.15in, 1fr),
  gutter: 0.2in,

  // ========== LEFT SIDEBAR ==========
  {
    // --- Technical Skills ---
    sidebar-heading("Technical Skills")

    skill-category("Programming Languages", "JavaScript (ES6+), TypeScript, Python, Dart, Go")
    skill-category("Frameworks & Libraries", "Angular, React.js, Redux, React Hooks, React Router, Node.js, Express.js, Next.js, Flutter, FastAPI, Flask, TypeORM, Sequelize")
    skill-category("Databases", "PostgreSQL, MSSQL, MySQL, MongoDB, Redis")
    skill-category("Cloud Platforms", "Azure, AWS, Google Cloud")
    skill-category("DevOps & Tools", "Docker, Devcontainers, Jenkins, Git, GitHub Actions, GitLab CI/CD, NGINX, Webpack, Postman, Datadog, Linux")
    skill-category("Data Tools", "Pandas")
    skill-category("Testing", "Jest, Mocha, Cypress, Playwright")
    skill-category("Design Tools", "Figma, Adobe XD, Photoshop, Illustrator, Balsamiq")
    skill-category("Architecture & Patterns", "RESTful APIs, GraphQL, Microservices, MVC, MVVM, SOLID Principles")
    skill-category("AI-Assisted Development", "Claude Code, Cursor")

    // --- Education ---
    sidebar-heading("Education")
    text(weight: "bold", size: 9.5pt, "B.Tech - Information Technology")
    linebreak()
    text(size: 9pt, "Karunya University, India")
    linebreak()
    text(size: 9pt, style: "italic", "2008 - 2013")
  },

  // ========== RIGHT MAIN COLUMN ==========
  {
    // --- Professional Experience ---
    section-heading("Professional Experience")

    job-entry(
      "Sr. Full-Stack Engineer",
      "Latcha and Associates Inc.",
      "Farmington Hills, MI",
      "[Dec 2020 - Present]",
    )

    set list(marker: [•], body-indent: 0.3em, spacing: 1.2em)

    [
      - *OEM Marketing Platform:* Collaborating with cross-functional teams (Data, IT, Creative) to architect an enterprise-grade distributed microservices marketing platform for a major automotive OEM using NestJS, NATS messaging, Prisma ORM, Redis caching, MySQL, and XMPie integration on Azure, with RBAC, SSO/2FA auth, and trunk-based CI/CD across three environments. Authored SDLC policies, architecture diagrams, and system design documentation in Confluence.
      - *QR Code Tracking:* Modernized legacy PHP QR system with a Next.js app featuring better-auth authentication, Drizzle ORM, dynamic label generation (PNG/SVG), and Google Analytics tracking via custom redirect URLs. Leveraged AI-assisted development with Claude Code to accelerate delivery and improve code quality.
      - *Marketing IQ Platform:* Maintained and optimized the MIQ platform for Volkswagen with XMPie integration, supporting bulk operations, event-based processing, and real-time Car-Net telemetry using Node.js and Angular. Used Pandas to analyze mismatches in customer count and profile attribute files received from a VW data vendor. Revamped the Angular frontend for a smoother UI/UX. Implemented SQL connection pooling and Gzip-compressed asset delivery, significantly reducing campaign processing time by resolving connection lags. Updated Confluence documentation for testing processes and new feature workflows.
      - *Platform Migration:* Refactored legacy Angular/Node.js codebase and REST APIs, driving UI/UX enhancements that improved task completion.
    ]

    v(0.3em)

    job-entry(
      "Software Engineer",
      "CrowdANALYTIX",
      "Bangalore, India",
      "[Oct 2015 - Dec 2020]",
    )

    [
      - *Belongings Check:* Built a care center check-in app using Angular, React, and Flutter (iOS/Android), reducing wait times. Initially prototyped with Angular PWA/WebRTC, then migrated to Flutter after cross-browser issues.
      - *dataX Platform:* Designed responsive Angular UI for ML workflows with bulk image processing and real-time analytics. Built RESTful APIs with Node.js and MongoDB, improving data retrieval performance. Leveraged Pandas for data cleaning and exploratory analysis.
      - *dataX Sync:* Built Angular UI with strict client/server-side validations for GS1 certification workflows. Integrated Stripe payments and processed thousands of product certifications.
      - *Catalog Repository:* Architected Node.js/Express.js backend on GCloud to query 10M+ Walmart product records in sub-second time using Redis and MongoDB, with an Angular frontend for high availability.
    ]
  },
)
