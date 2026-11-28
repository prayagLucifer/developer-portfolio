# API Integration Summary

## REST API
A REST API allows applications to communicate and exchange data over HTTP. It uses methods such as GET to retrieve information from a server. API responses are commonly provided in JSON format.

## HTTP Status Codes
- 200 OK: The request was successful.
- 404 Not Found: The requested resource could not be found.

## jq Filters
jq is a command-line JSON processor used to extract and filter JSON data.
- `jq 'length' sample_posts.json` counts the number of posts.
- `jq '{name: .name, repos: .public_repos}' github_profile.json` extracts selected GitHub profile fields.

## API Sources
- GitHub Users API: https://api.github.com/users/prayagLucifer
- JSONPlaceholder: https://jsonplaceholder.typicode.com/posts
