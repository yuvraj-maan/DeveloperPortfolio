# REST API Summary

## What is a REST API?
A REST API (Representational State Transfer Application Programming Interface) is a web service that allows two applications to communicate over HTTP using standard methods like GET, POST, PUT, and DELETE. It exposes resources through structured URLs and typically exchanges lightweight JSON data.

## HTTP Status Codes Observed
- **200 OK:** Indicates that the request succeeded and the server returned the expected data (observed when fetching GitHub user profile and JSONPlaceholder posts).
- **404 Not Found:** Indicates that the requested resource or endpoint could not be found on the server (for example, requesting a non-existent user or route).

## `jq` Filter Explanation
Filter used: `jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`
- `{ ... }`: Creates a new JSON object with only the selected fields.
- `name:.name`: Reads `.name` from the input JSON and stores it under `name`.
- `repos:.public_repos`: Reads `.public_repos` and stores it under `repos`.
- `followers:.followers`: Reads `.followers` and stores it under `followers`.
- `joined:.created_at`: Reads `.created_at` and stores it under `joined`.
