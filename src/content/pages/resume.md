---
title: "Resume"
description: "Resume of Federico Moyá, staff engineer working on backend and data infrastructure."
---

[Download PDF version](/resume.pdf)

**Staff Engineer | Backend and data infrastructure | PostgreSQL, ClickHouse, Rust, Ruby**

Montevideo, Uruguay (UTC-3) | [github.com/f-moya](https://github.com/f-moya) | [linkedin.com/in/federico-moya](https://www.linkedin.com/in/federico-moya) | [fmoya.dev](https://fmoya.dev/)

## Summary

Staff engineer with 10 years of experience designing and operating production web platforms and data infrastructure. Founding engineer at Qlty and long-time Code Climate engineer.

## Skills

- **Languages:** Ruby, Rust, TypeScript, SQL
- **Backend and web:** Ruby on Rails, Sidekiq, Sinatra, Remix, React
- **Data:** PostgreSQL, MySQL, ClickHouse, MongoDB, Redis, Kafka
- **Infrastructure and observability:** AWS (ECS, RDS), Docker, Terraform, GitHub Actions, Datadog, Grafana, Sentry

## Experience

### Staff Engineer, AirOps | Jul 2025 - Present

Data infrastructure and analytics APIs for [AirOps](https://www.airops.com/), an AI search visibility platform with a ClickHouse cluster of 90B+ rows (about 40 TiB of raw data). Ruby on Rails, PostgreSQL, ClickHouse, Sidekiq, Terraform, Datadog, MCP.

- Led the migration of the analytics platform from PostgreSQL to ClickHouse, reducing p95 latency of the core endpoints from minutes to under one second.
- Owned the data extraction pipeline: processed scraped AI answer-engine responses from third-party providers, extracted answers and citations, and persisted them for analytics.
- Configured and maintained PostgreSQL-to-ClickHouse replication with ClickPipes, and built a custom delivery pipeline for critical data (about 19M records per day) with zero-downtime cutovers.
- Co-designed the Agent Analytics ingestion pipeline, which receives CDN request logs through a Node.js service and stores 30B+ rows in ClickHouse, and built its reporting layer.
- Hardened the pipeline under concurrency, finding and resolving latent locking and data-delivery defects in production.
- Optimized ClickHouse resource usage, cutting the memory consumption of ingestion workloads by up to 13x.
- Led incident response and root-cause analysis for production database incidents across PostgreSQL and ClickHouse, documenting causes in postmortems and runbooks and introducing safeguards to prevent recurrence.
- Set up and managed Grafana, defining alerts on data health checks across the pipelines.
- Architected and implemented the semantic query layer for analytics, exposed to AI agents through MCP: a declarative interface of metrics, dimensions and filters.
- Diagnosed and resolved performance bottlenecks in reporting, taking multi-hour requests down to seconds.
- Improved PostgreSQL health and capacity: removed about 40 GB of redundant indexes, resolved a CPU saturation incident and added monitoring and alerting.
- Re-architected the LLM batch-processing pipeline for reliability, with failure handling and usage attribution.
- Established engineering standards and tooling: architecture decision records, custom linters, automated review rules, the postmortem process and operational runbooks.

### Founding Software Engineer, Qlty | May 2024 - Jun 2025

[Qlty](https://qlty.sh/): code quality platform and open-source Rust CLI (3k+ GitHub stars), successor to Code Climate. Rust, Remix, TypeScript, Terraform, AWS.

- Started the Qlty web application as a founding member; it runs in production at qlty.sh, built on Remix.
- Built the web application's GitHub integration.
- Managed the AWS infrastructure with Terraform.
- Contributed to the Rust CLI's git integration.
- Contributed to the CLI's code coverage reporting.

### Sr. Software Engineer, Code Climate | Feb 2020 - Apr 2024

Code Climate Quality and Velocity. Ruby on Rails, React, TypeScript, Kafka, MongoDB, AWS.

- Upgraded Rails from 4 to 6 and Ruby, optimized slow components and reduced Docker image sizes.
- Developed new analyzers in several languages (PHP, JavaScript, Go, Python, Scala) and a browser extension.
- Built Velocity features (Rails, React) that aggregate GitHub and Jira data for engineering managers.
- Operated production systems (on-call, databases, deployments) and built CI pipelines.
- Collaborated with customer support to resolve issues and presented new features to clients.

### Software Engineer, Loopstudio | Jan 2016 - Jan 2020

Built the cart and product selector flows for seatcoversunlimited.com, an ERP for a US manufacturer, and three messaging connectors (Facebook, Instagram, Twitter) for the LiveChat marketplace. Ruby on Rails, Sinatra, Sidekiq, Heroku.

## Open Source

- **[Code Climate test-reporter](https://github.com/qltysh-archive/test-reporter) (Go):** 15 merged PRs across coverage format support and release automation
- **[Code Climate analyzer engines](https://github.com/qltysh-archive):** 48 merged PRs across 15 engines (ESLint, RuboCop, PHP_CodeSniffer, PHPMD and others)
- **[Qlty and Code Climate CLI](https://github.com/qltysh/qlty):** 18 merged PRs covering releases and plugin support
- **[SimpleCov](https://github.com/simplecov-ruby/simplecov) and [simplecov_json_formatter](https://github.com/codeclimate-community/simplecov_json_formatter):** JSON formatter documentation and tests; contributor to the formatter gem
- **Other contributions:** Code Climate API documentation (5 merged PRs), the non-profit ApprenticeshipStandards.org Rails application (3 merged PRs) and authzed-rb, the SpiceDB Ruby client (1 merged PR)
- **[Stack Overflow](https://stackoverflow.com/users/5302191/federico-moya):** 9 answers, including a GitHub Actions answer with 72 votes

## Education

- B.S. Computer Science, Universidad Católica del Uruguay, Dec 2019
- Certificate of Proficiency in English, University of Michigan, Dec 2020
