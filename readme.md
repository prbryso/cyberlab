\# Cyber Lab — Flutter Architecture (Option B)



This project uses a scalable, enterprise-grade modular architecture designed for long-term growth.



\## Core Principles

\- Feature modules are isolated but share common UI and theme.

\- All shared logic lives in /core and /services.

\- UI components follow a consistent design system.

\- Modules contain their own UI, logic, data, and widgets.



\## Folder Overview

\- lib/core → routing, errors, constants, extensions

\- lib/data → models, repositories, mock data

\- lib/services → simulation engines and analytics

\- lib/theme → colors, typography, spacing, theme

\- lib/ui → shared screens, components, layout

\- lib/modules → feature modules (Password Cracking, Encryption Explorer, Phishing Detective)

\- assets → images, icons, illustrations, mock data



\## Scripts

\- setup\_cyber\_lab.sh → creates folder structure

\- create\_placeholders.sh → creates placeholder Dart files



\## Next Steps

1\. Implement theme system

2\. Build shared UI components

3\. Implement module UIs

4\. Add simulation engines

5\. Connect routing

