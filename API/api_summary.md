# API Summary

## What is a REST API?
A REST API lets two programs talk to each other over the internet using HTTP. Each thing (a user, a post) has its own URL, and requests like GET or POST say what to do with it. The server usually replies with data in JSON format.

## HTTP Status Codes Observed
- **200 OK**: the request succeeded and the server returned the data.
- **404 Not Found**: the requested resource does not exist (for example, a username that isn't registered).

## jq Filter Used
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `jq`: command-line JSON processor
- `{ ... }`: builds a new JSON object with only the chosen fields
- `name:.name`: new key `name`, value taken from the top-level `name` field
- `.public_repos`, `.followers`, `.created_at`: same idea for the other fields
