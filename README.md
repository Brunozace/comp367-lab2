# COMP367 Maven Web App

Simple JSP-based web app for COMP367 lab demonstrating CI with Jenkins.

## What it does
- Shows a simple "Welcome to COMP367" message.
- Built as a WAR using Maven (packaging `war`).

## Build locally
1. Install Java 17+ and Maven 3.9+.
2. From repo root run:
   ```
   mvn -B clean verify
   ```
3. Deploy `target/comp367-webapp-1.0-SNAPSHOT.war` to a servlet container (e.g., Tomcat/Jetty).

## Jenkins pipeline
Pipeline is defined in `Jenkinsfile` for "Pipeline script from SCM" with a Poll SCM trigger. Stages:
- Checkout (`checkout scm`)
- Build & Test (`mvn -B clean verify` using `sh` on *nix or `bat` on Windows)
- Archive Artifact (`target/*.war`)
- Post: publish Surefire test results

## GitHub issue & PR (lab steps)
- Next change will make the greeting time-aware (morning/afternoon) and personalize with your name; track that work in an issue and PR per the assignment.
