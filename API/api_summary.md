# API Interaction Summary

**Student:** Aarna Vashist | **Roll No:** 2601730401

## 1. What is a REST API?
A REST API is a web interface that lets applications communicate over HTTP using standard methods like GET, POST, PUT, and DELETE. Clients send requests to specific endpoint URLs to read or modify resources. In return, the server sends back structured data, most commonly in JSON format.

## 2. HTTP Status Codes Observed
- **200 OK:** The request succeeded and the server returned the requested data.
- **404 Not Found:** The requested resource or endpoint could not be found on the server.

## 3. jq Filter Breakdown
Filter used: `{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}`
- `{ ... }` builds a new JSON object with only the chosen fields.
- `name:.name` maps the profile `name` value to `name`.
- `repos:.public_repos` maps `public_repos` to `repos`.
- `followers:.followers` maps `followers` to `followers`.
- `joined:.created_at` maps `created_at` to `joined`.
