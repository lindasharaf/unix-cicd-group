# Restaurant Recommender – CI/CD Project

UNIX Environment and Tools — An-Najah National University
Instructor: Dr. Ahmed Awad

A restaurant recommendation web app with a full CI/CD pipeline:
code is uploaded to GitHub with a bash script, and Jenkins automatically
pulls, builds, tests and deploys it to Docker containers.

## Team

| Member | Part | Files |
|---|---|---|
| Linda Sharaf | CI/CD and deployment | `Jenkinsfile`, `Dockerfile`, `docker-compose.yml`, `.dockerignore`, `push.sh` |
| Serene Najjar | Backend and database | `server.js`, `recommend.js`, `package.json`, `package-lock.json`, `database/init.sql` |
| Shahd Abu Haiba | Frontend and testing | `public/index.html`, `public/style.css`, `public/app.js`, `tests/recommend.test.js`, `.gitignore` |

Changes are made on personal branches and merged into `main` through pull requests after review.

## How it works

1. The database stores food words, their synonyms, and restaurants.
2. The user types a word (e.g. *pizza*) in the web page.
3. The app returns the word's synonyms and the best-rated matching restaurants.

## Tech stack

Ubuntu 24.04 server · Node.js + Express · MySQL 8 · Docker Compose · Jenkins · GitHub

## Pipeline (Jenkinsfile)

Jenkins checks this repo every minute (Poll SCM). On every new commit to `main`:

**Checkout → Build** (`npm ci`, syntax check) **→ Test** (`npm test`) **→ Deploy** (`docker compose up -d --build`) **→ Verify** (`/api/health`)

## Run locally

    npm install
    npm test
    docker compose -p restaurant up -d --build

Then open `http://<server-ip>/`.

## Upload changes

    ./push.sh "describe your change"
