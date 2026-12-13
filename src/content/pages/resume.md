---
title: "Resume"
description: "Resume of Federico Moyá, staff engineer working on backend and data infrastructure."
---

[Download PDF version](/resume.pdf)

**Staff Engineer | Backend and data infrastructure | PostgreSQL, ClickHouse, Rust, Ruby**

Montevideo, Uruguay (UTC-3) | [github.com/f-moya](https://github.com/f-moya) | [linkedin.com/in/federicomoya](https://www.linkedin.com/in/federicomoya) | [fmoya.dev](https://fmoya.dev/)

## Summary

Staff engineer at AirOps with 10 years of experience designing and operating production web platforms and data infrastructure. Previously founding engineer at Qlty and, before that, a Code Climate engineer for four years.

## Skills

- **Languages and frameworks:** Ruby (Rails, Sidekiq), Rust, TypeScript (Remix, React), SQL
- **Data:** PostgreSQL, MySQL, ClickHouse, MongoDB, Redis, Kafka
- **Infrastructure and observability:** AWS (ECS, RDS), Docker, Terraform, GitHub Actions, Datadog, Grafana, Sentry

## Experience

### Staff Engineer, AirOps | Jul 2025 - Present

Data infrastructure and analytics APIs for [AirOps](https://www.airops.com/), an AI search visibility platform with a ClickHouse cluster of 90B+ rows (about 40 TiB of raw data). Ruby on Rails, PostgreSQL, ClickHouse, Sidekiq, Terraform, Datadog, MCP.

- Led the migration of the analytics platform from PostgreSQL to ClickHouse, cutting p95 latency of the core endpoints from minutes to a few hundred milliseconds.
- Cut LLM API costs by about 50% by re-architecting the AI processing pipeline from synchronous calls to batch processing, with failure handling and usage attribution.
- Delivered customer-facing features end to end, owning each from the initial customer request through design in Figma to backend and frontend implementation and ongoing operation.
- Owned the data extraction pipeline that turns raw responses from third-party AI providers into structured, queryable records for analytics.
- Configured and maintained PostgreSQL-to-ClickHouse replication with ClickPipes, and built a custom delivery pipeline for critical data (about 19M records per day) that runs reliably with parallel workers and supports zero-downtime cutovers.
- Co-designed the ingestion pipeline for CDN request logs, storing 30B+ rows in ClickHouse, and built its reporting layer.
- Designed and operated the ClickHouse database end to end, covering schema design, query performance and ongoing optimization.
- Operated the Rails application and its background-processing infrastructure, leading incident response and root-cause analysis across it and the PostgreSQL and ClickHouse databases, and introducing safeguards to prevent recurrence.
- Set up and managed Grafana, defining alerts on data health checks across the pipelines.
- Architected and implemented the semantic query layer for analytics, exposed to AI agents through MCP: a declarative interface of metrics, dimensions and filters.
- Led PostgreSQL health and capacity on AWS RDS, covering multiple version upgrades, instance sizing, removal of about 40 GB of redundant indexes, and monitoring and alerting.
- Defined how the team records design decisions, enforces conventions and learns from incidents, through architecture decision records, custom linters and automated code review, postmortems and operational runbooks.

### Founding Software Engineer, Qlty | May 2024 - Jun 2025

[Qlty](https://qlty.sh/): code quality platform and open-source Rust CLI (3k+ GitHub stars), successor to Code Climate. Rust, Remix, TypeScript, Terraform, AWS.

- Started the Qlty web application as a founding member; it runs in production at [qlty.sh](https://qlty.sh/), built on Remix.
- Designed and built Qlty's code coverage product end to end: the overall design, the web application, the Rust CLI, and the data extraction and ingestion behind it.
- Built the web application's GitHub-based sign-in, access control and data syncing: users authenticate with GitHub, and every permission in the product derives from their GitHub access.
- Contributed to the web application's AI features: explanations of static analysis issues and suggested code fixes, both opt-in per workspace.
- Built the Rust CLI's git layer: change detection against the merge base so checks run only on changed code, fetching and caching of shared configuration from git repositories, and result caching keyed to the commit and working-tree state so repeat runs skip unchanged files.
- Co-maintained the AWS infrastructure behind the web application, defined as code with Terraform.

### Sr. Software Engineer, Code Climate | Feb 2020 - Apr 2024

Code Climate Quality and Velocity. Ruby on Rails, React, TypeScript, Kafka, MongoDB, AWS.

- Together with a colleague, migrated all of Code Climate's infrastructure to a brand-new AWS account, rebuilding it with Terraform and using VPC peering for the cross-account networking.
- Led the upgrade of Code Climate Quality from Rails 4 to 6, along with Ruby, with no downtime.
- Maintained the self-managed, three-node Apache Kafka cluster across three EC2 machines, built from custom machine images and coordinated with ZooKeeper, and kept it running in production.
- Maintained the self-managed, three-node MongoDB replica set and kept it running in production.
- Built multiple web application features end to end in Rails and React, including Velocity features that aggregate GitHub and Jira data for engineering managers.
- Developed new analyzers in several languages (PHP, JavaScript, Go, Python, Scala) and a browser extension.
- Carried production on-call and owned deployments for Code Climate Quality, and built its CI pipelines.
- Collaborated with customer support to resolve issues and presented new features to clients.

### Software Engineer, Loopstudio | Jan 2016 - Jan 2020

Built the cart and product selector flows for seatcoversunlimited.com, an ERP for a US manufacturer, and three messaging connectors (Facebook, Instagram, Twitter) for the LiveChat marketplace. Ruby on Rails, Sinatra, Sidekiq, Heroku.

## Open Source

- **[simplecov_json_formatter](https://github.com/codeclimate-community/simplecov_json_formatter):** authored the JSON output format for [SimpleCov](https://github.com/simplecov-ruby/simplecov), Ruby's standard code coverage library. Published as a gem that SimpleCov depends on, with over 280M downloads, used by CI coverage tools across the Ruby ecosystem. Also wrote the formatter's documentation and tests in SimpleCov itself.
- **[Code Climate test-reporter](https://github.com/qltysh-archive/test-reporter) (Go):** open-source CLI that uploads test coverage from CI to Code Climate. Added support for SimpleCov's JSON coverage output and automated its release process.
- **[Code Climate analyzer engines](https://github.com/qltysh-archive):** open-source wrappers that run static analysis tools (ESLint, RuboCop, PHP_CodeSniffer, PHPMD and others) inside Code Climate Quality. Kept them current with new tool releases and added monorepo support to the ESLint engine.
- **[Qlty CLI](https://github.com/qltysh/qlty):** open-source code quality CLI (formerly the Code Climate CLI). Added support for more static analysis tools and improved its release pipeline.
- **[Stack Overflow](https://stackoverflow.com/users/5302191/federico-moya):** top answer explains how to get the current branch in GitHub Actions (72 votes, on a question with about 480k views)

## Education

- B.S. Computer Science, Universidad Católica del Uruguay, Dec 2019
- Certificate of Proficiency in English, University of Michigan, Dec 2020
