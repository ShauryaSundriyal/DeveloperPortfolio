
# API Integration Summary

## 1. What is a REST API?
A REST API allows applications to communicate with each other over HTTP using standard methods and endpoints.

## 2. GitHub API
The GitHub Users API was used to retrieve public profile information such as name, public repositories, followers and account creation date.

## 3. JSONPlaceholder API
The JSONPlaceholder Posts API was used to retrieve sample post data in JSON format.

## 4. HTTP Status Codes
- **200 OK:** The request was successful.
- **404 Not Found:** The requested resource could not be found.

## 5. What is jq?
jq is a command-line tool used to filter, extract and process JSON data.

Example:
`jq 'length' API/sample_posts.json`

This command counts the number of items in a JSON array.
