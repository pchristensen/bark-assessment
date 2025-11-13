# Notes

## Start time: 10:14am Thu 20251113
Requirements: https://gist.github.com/brandonhilkert/76f8f273d33995762e04c48c38aa9c04

## Requirements Plan
(This is basically a restatement of the requirements, but rephrasing it in my own words helps me internalize it. It also gives me reference numbers for each requirement (e.g. Notes#show is 2.1.2))

(*) denotes that a requirement has been completed

1. (*) Models
    1. (*) User
        1. fields
            1. username
    2. (*) Note
        1. belongs_to User (required)
        2. fields
            1. title
            2. body
            3. tags

2.  (*)Controllers (API endpoints)
    1. (*) Notes
        1. index
        2. show
        3. create
        4. update
        5. destroy
    2.  (*) return JSON endpoints

3. (*) Auth

4. (*) Tests
    - "representative"
    - I didn't have time to include complete auth scoping tests, but the one in "GET /index" shows the point

5. (*) Optional
    (*) 1. Endpoint to search notes by tag
    (*) 2. Endpoint to return all notes created in the last 7 days

6. Deliverables
    1. Link to public Github repo
        - Link: 
    2. Documentation (see #7)

7. Documentation (README)
    1. Setup instructions
        - there's no requirement to have an interface for creating users, so they will be created from console (be sure to document)
    2. 1-2 paragraphs about design decisions
    3. What you would add/change if this were a production system


## Plan of Attack and Implementation Notes

1. Create models
```
# User
# - username
# (will add auth fields later)
rails g model User username:string
```

```
# Note
# - title:string
# - body:text
# - tags:text # I wanted this to be jsonb but SQLite doesn't support it
# - user:belongs_to
rails g model Note title:string body:text tags:text user:belongs_to
```

2. Create controllers
    - Rails built-in is fine for this
    - I had to clean out some stuff because I started the project as a regular Rails app (see commit 6267c2febb)

3. Add Auth
    - API keys, check with `has_secure_token`
    - Add discussion of JWT or username/password options in Documentation

4. Testing
    - prefer Rspec