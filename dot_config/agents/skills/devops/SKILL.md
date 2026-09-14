---
name: devops
description: >
  REQUIRED for any cloud infrastructure (AWS, Heroku, etc) related tasks,
  checking production logs or calling external API for debugging production issues.
  Triggers: deploy, logs, aws, heroku, debug production, cloud, infrastructure,
  devops.
  ONLY trigger when working on a code project.
---

# DevOps Skill

This skill enforces the use of reusable scripts for cloud related operations
instead of using /tmp or ad-hoc scripts when working on code projects.

## Core Principles

1. **Scripts over ad-hoc commands** — Scripts used to retrieve information from
   the cloud, logs, filtering patterns, should be stored on the project folder
   and re-used.
2. **Scripts SHOULD evolve**: treat those scripts as part of the code, those
   scripts can evolve by adding parameters to make them more flexible.
3. **Scripts SHOULD be chainable**: following the UNIX philosophy, prioritize
   making each script do a single thing right and make the output usable by
   other scripts.
4. **Scripts MUST be local**: place scripts related to a single project within
   the project folder and direct output to the same folder. Use sub-folders for
   that following the project conventions or asking the user where to place them.
   In most cases, placing scripts in the `scripts/` folder and placing temporal
   output on `tmp/` should be right.
5. **Scripts SHOULD be tracked**: One-off scripts can be left untracked, but
   once the script is being reused a couple of times, it should be added to the
   project.
6. **MUST use safe defaults**: Scripts should be safe and not modify
   cloud resources or overwrite local data. Unsafe operations MUST be warned.
7. **Usable by humans and AGENTS**: Make sure that scripts are flexible, making
   interactive operation (good for humans) optional by using ENV vars or
   parameters.

## AWS CLI Access

Whenever possible use an explicit read-only profile on the script so they can be
run without extra requirement.

Scripts that need special access should rely on ENV variables and confirm
operations.

## Script Template

Do not use extensions for scripts, use clear and short names (clarity over
brevity), scripts can be written on any language (see coding skill).

Make sure to use `set -euo pipefail` or any good practice to make scripts fail
fast and clear.
