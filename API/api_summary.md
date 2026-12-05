# API Summary

## What is a REST API?

A REST API is a way for programs to talk to each other over the internet using normal HTTP requests. A client sends a request to a URL, and the server replies with data, usually in JSON format. Each URL stands for a resource, such as a user or a post, and a method like GET is used to read it.

## HTTP Status Codes Observed

- **200 OK**: the request worked and the server sent back the data. I saw this when I fetched my own GitHub profile.
- **404 Not Found**: the resource I asked for does not exist. I saw this when I requested a GitHub user that does not exist.

## jq Filter Used
cat > API/api_summary.md << 'EOF'
# API Summary

## What is a REST API?

A REST API is a way for programs to talk to each other over the internet using normal HTTP requests. A client sends a request to a URL, and the server replies with data, usually in JSON format. Each URL stands for a resource, such as a user or a post, and a method like GET is used to read it.

## HTTP Status Codes Observed

- **200 OK**: the request worked and the server sent back the data. I saw this when I fetched my own GitHub profile.
- **404 Not Found**: the resource I asked for does not exist. I saw this when I requested a GitHub user that does not exist.

## jq Filter Used

    jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

- `jq` reads the JSON and applies the filter to it.
- `{ ... }` builds a new, smaller JSON object from the original data.
- `name:.name` creates the key `name` and fills it with the `name` field of the profile.
- `repos:.public_repos`, `followers:.followers` and `joined:.created_at` do the same for the other three fields, renaming them to shorter keys.

I also used `jq length` on the JSONPlaceholder posts file, which counts the items in the array.
