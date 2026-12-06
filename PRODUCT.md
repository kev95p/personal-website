# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

Two audiences, weighted equally (confirmed):

- **Recruiters and hiring managers** deciding whether Kevin Pleitez is worth an interview for a mobile, backend, or fullstack role. They usually skim on a laptop or phone between other candidates, and need role, seniority, stack, and recent employers in seconds.
- **Prospective freelance clients** (companies or individuals) deciding whether to hire Kevin for a mobile or backend project. They need to know what he can build, see proof that he has shipped it, and find a way to reach him.

## Product Purpose

A personal website that works as Kevin's living CV and portfolio. Success means a qualified visitor (recruiter or client) reaches out by email or LinkedIn, or keeps him on their shortlist.

## Positioning

A fullstack developer with 7+ years of experience who covers native iOS (SwiftUI/UIKit), native Android (Kotlin/Jetpack Compose), cross-platform (Flutter, KMP), and backend (Node.js/NestJS, Java/Spring Boot, PHP/Laravel). He has shipped high-scale retail work (Walmart Centroamérica e-commerce app, through Business Development Group) and fintech work (NIU App). He also uses AI-assisted development workflows (Claude Code, Gemini CLI, Copilot, OpenCode, SDD) every day. One person who can own a mobile app end to end, from the native clients to the services behind them.

## Operating Context

- Site at https://me.kpleitez.dev, built and deployed to the VPS with `scripts/deploy-vps.sh`.
- Visitors arrive from LinkedIn, job applications, GitHub, and direct links. Many look at it on a phone.
- Content lives in `src/data/profile.ts` and drives every section: hero, experience, education, skills, certifications, contact.

## Capabilities and Constraints

- Astro 6 static site (SSG), TypeScript strict, pnpm, Node >= 22.12. No SSR, database, or backend.
- **Languages:** must be bilingual, **English + Spanish**, with a way to switch (confirmed). Currently English only; bilingual support is not built yet.
- Contact is by email and the social links only. There is no contact form.
- Open decisions: how language switching works (routes such as `/es/` versus a toggle), and whether to offer a downloadable PDF CV (not requested).

## Brand Commitments

- Name: **Kevin Pleitez**. Title: **Fullstack Developer**. Based in San Salvador, El Salvador.
- Public profiles: LinkedIn `https://www.linkedin.com/in/kpleitez/`, GitHub `https://github.com/kev95p`.
- Existing assets: `src/assets/profile-photo.jpg`, `public/favicon.svg`, OG image and Apple touch icon, self-hosted Inter fonts.

## Evidence on Hand

- Work history, education, skills, and certifications in `src/data/profile.ts`. Employer work (Walmart CA app, NIU App) is described in text only. No store links or screenshots of employer apps have been confirmed for public use.
- Approved public projects to feature (confirmed):
  - **GL.iNet Router Skill**: https://github.com/kev95p/glinet-router-skill. A read-only GL.iNet router diagnostics skill (Python) following the Agent Skills standard: clients, WAN/DNS, WireGuard, per-client bandwidth. Backs up the AI-assisted development positioning.
  - **Simple Hardware Monitor**: https://github.com/kev95p/simple-hardware-monitor. A Flutter hardware monitor for a 1920x480 display, using Open Hardware Monitor's web service. A screenshot exists in the repo at `screenshots/image.png`.
- **Absent, do not fabricate:** testimonials, client names beyond the listed employers, metrics or impact numbers, downloads or stars, and certificate issuers or dates (certifications are listed by name only).

## Product Principles

1. **Scannable first.** A recruiter must get role, stack, and recent experience within the first screen and a quick scroll.
2. **Proof over claims.** Where there is real evidence (projects, employers), show it. Never pad with invented numbers or endorsements.
3. **Two audiences, one page.** Serve hiring and freelance equally: clear contact paths, and no copy that only speaks to one of them.
4. **Equal in both languages.** The English and Spanish versions carry the same content and quality.
5. **Fast and static.** Keep it lightweight and SSG-friendly on the VPS nginx container.

## Accessibility & Inclusion

No product-specific requirement established beyond standard WCAG AA practice. The existing skip link and focus styles should be preserved.
