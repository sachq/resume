#import "@preview/ilm:1.4.2": *

#set text(lang: "en", font: "Avenir Next")

#show: ilm.with(
  title: [Software Development\ Life Cycle (SDLC) Policy Guidance],
  author: "Latcha & Associates Inc.",
  date: datetime.today(),
  abstract: [
    *MAX Platform v2.0*
    This policy defines the high-level requirements for providing business program managers, technical project managers, and other stakeholders guidance to support the approval, planning, and lifecycle development of the MAX Platform v2.0, aligned with the Information Security Program and SOC 2 compliance requirements.
  ],
  preface: [
    = About This Document

    The MAX Platform is a marketing automation system supporting Mercedes-Benz sales and after-sales teams for passenger cars and vans. This SDLC policy ensures consistent, repeatable processes that maintain information security at every stage of development.

    = Revision History

    #table(
      columns: (auto, auto, auto, auto, 1fr, auto),
      table.header[Version][Date][Editor][Approver][Description][Format],
      [1.0], [01-19-2026], [Sachin Thomas], [Philip Newman], [Initial release for MAX Platform v2.0], [.pdf],
    )
  ],
  figure-index: (enabled: true),
  table-index: (enabled: true),
  listing-index: (enabled: true),
)

= Roles and Responsibilities

#table(
  columns: (auto, 1fr),
  table.header[Role][Responsibilities],
  [CISO / Security Lead],
  [Responsible for updating, reviewing, and maintaining this policy. Ensures alignment with SOC 2 requirements and oversees security controls implementation.],

  [Engineering Manager / Tech Lead],
  [Responsible for enforcing development standards, code review approvals, and ensuring secure coding practices. Manages deployment approvals for staging and production environments.],

  [Developers],
  [Responsible for following secure coding standards, participating in code reviews, writing unit and integration tests, and documenting changes. Must complete annual secure code training.],

  [DevOps / Platform Engineers],
  [Responsible for CI/CD pipeline maintenance, infrastructure security, environment configuration, and deployment automation. Ensures separation between development and production environments.],

  [QA / Test Engineers],
  [Responsible for test planning, execution, and validation. Ensures system readiness before deployment and conducts security testing checkpoints.],

  [Project Managers],
  [Responsible for coordinating development phases, managing timelines, facilitating stakeholder communication, and ensuring proper documentation throughout the SDLC.],
)

= Policy

Latcha must establish and maintain processes for ensuring that the MAX Platform v2.0 follows an SDLC process which is consistent and repeatable, and maintains information security at every stage.

= Software Development Phases and Approach

The MAX Platform v2.0 development follows an *Agile/Iterative* approach with the following phases:

== Determine System Need Phase

The period in which system needs are identified through stakeholder requirements gathering, market analysis, and Mercedes-Benz OEM requirements. Decisions are made whether to commit resources to address identified needs, including feature requests for journey builders, channel integrations, and RBAC enhancements.

== Define System Requirements Phase

User requirements are broken down into detailed technical specifications for microservices architecture, API contracts, and data models. Security requirements and controls are identified through information security risk assessment, including authentication flows, authorization rules, and data protection measures.

== Design System Components Phase

Requirements are transformed into technical specifications guiding development. Decisions address functional, interface, data, and security requirements for NestJS microservices, NATS messaging patterns, Prisma ORM schemas, and Redis caching strategies. Design activities are conducted iteratively within sprint cycles.

== Build System Components Phase

Detailed system designs are transformed into coded software units within the monorepo structure. Each unit undergoes thorough testing including security vulnerability scans. System documentation supporting deployment and operations is developed concurrently.

== Evaluate System Readiness Phase

Ensures the system satisfies user requirements and security standards. Independent testing measures the system's ability to perform required functions with acceptable quality, performance, and security. Upon completion, system readiness for deployment is determined.

== System Deployment Phase

The final phase where the system is released to staging environment for validation, then promoted to production. Deployments follow the established promotion flow:

#align(center)[
  *Development* → *Staging* → *Production*
]

Manual approval gates are required for staging and production environments.

= Project Management Approach

MAX Platform v2.0 follows *Agile Development* methodology with trunk-based development. The approach includes:

- Sprint-based iterative development cycles
- Continuous integration with PR-triggered pipelines
- Code review requirements (2 approvers)
- Staged delivery through three environments

= Secure System Engineering Principles

Information security implications are addressed and reviewed regularly. Responsibilities for information security are defined and allocated to roles within the project management methods.

== Business Layer

- Mercedes-Benz OEM-specific RBAC system enforces role-based access restrictions
- Users can only access data within their assigned dealer group hierarchy
- Access requires unique user identification via SSO (Netstar) or email/password with 2FA
- JWT tokens enforce authorization at service boundaries

== Data Layer

- MySQL databases encrypted at rest using Azure-managed encryption
- Redis cache data protected with appropriate TTL and access controls
- Automated backups stored at secure offsite locations
- Data replication configured for disaster recovery

== Application Layer

- API Gateway architecture routes requests to appropriate microservices
- All data transferred using TLS 1.2 or higher
- NATS messaging secured within Azure virtual network
- API endpoints protected with authentication and rate limiting
- TOTP-based 2FA (RFC 6238 compliant) for non-SSO users

== Technology Layer

- All software dependencies reviewed and approved through vendor management process
- Open source packages scanned for vulnerabilities before adoption
- Security patches applied per established maintenance windows
- MFA enforced for GitHub Enterprise and Azure access

= SDLC Security Control Guidelines

The SDLC process adheres to the following information security controls:

== Separation of Duties

- Code reviews performed by individuals other than the code author
- Minimum 2 approvers required for all pull requests
- Personnel assigned to development/test environments are separated from production environment personnel
- Deployment approvals require authorized personnel not involved in code development

== Change Control

- All code changes follow trunk-based development with feature branches
- Emergency releases follow documented change control procedures
- Overrides of controls are authorized, documented, and reviewed
- All production changes require human approval; automated deployments to production are disallowed without such approval

== Secure Coding Standards

Developers must follow established secure programming standards including:

- NestJS best practices and patterns
- TypeScript strict typing requirements
- OWASP Top 10 vulnerability prevention
- ESLint rules enforcement (overrides require documented justification)
- Annual secure code training completion

== Environment Separation

Application development activity is separated from production and test environments:

- Three distinct environments: Development, Staging, Production
- Staging environment designed to match production configuration
- Access controls appropriate to each environment's sensitivity
- Manual deployment triggers required for staging and production

== Code Review Requirements

Code changes are reviewed by individuals who are knowledgeable in code review techniques and secure coding practices. Reviews must verify:

- Adherence to NestJS architectural patterns
- Proper TypeScript typing and error handling
- Security vulnerability prevention
- Test coverage requirements met
- Documentation completeness

== Quality Assurance Testing

QA testing prior to release includes testing of edge and boundary cases for user input fields, input validation testing, and security testing checkpoints.

== Production Data in Test Environments

When production data is used in test environments, the following requirements apply:

- Information Resource Owner approval required before production data use
- PII data must be masked, tokenized, or anonymized
- Testing uses a separate copy of production data with acceptable destination controls
- Data accessed on need-to-know basis with same access control procedures as production
- Separate authorization required each time production data is copied to test environment
- Data copying is logged for audit trail
- Production data securely erased upon completion of testing
- Test data and accounts removed before deployment to production
- Restricted information encrypted at rest and in transit
- Error messages handled securely without leaking sensitive information

== Credential Management

- Custom accounts, user IDs, and passwords removed from applications before production release
- No embedded credentials in source code
- Secrets managed through secure configuration management (Azure Key Vault or equivalent)
