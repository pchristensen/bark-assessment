# README

## Setup Instructions

1. (assuming you already have Ruby, Bundler, and Rails installed)
2. Install the necessary gems
    - `bundle install`
3. Initialize the database
    - `bin/rails db:migrate`
4. Run tests to verify behavior
    - `bin/rails rspec`
5. Create a user (repeat as needed)
    - start a Rails console (`bin/rails console`)
```
# you can supply `username: "<your text here>"` if you want to customize
user = User.create
user.api_key # You will need this to authenticate requests
```
6. Start the server
    - `bin/rails server`

7. The following API methods are available:
- GET /notes
- GET /notes/:id
- POST /notes
- PUT /notes/:id
- DELETE /notes/:id
- GET /recent
- GET /search_by_tag

You will need to pass the user's API key as an Authorization Bearer Token.

## Design Decisions
The data model was pretty clear from the requirements. I decided to stick as closely as possible to stock Rails for the executable code, with customizations for development quality of life items like Rspec vs Minitest, shoulda-matchers for more concise testing of model attributes, FactoryBot for more accurate testing objects vs mocks, and Faker for realistic variety of test data.

Given that authentication was a requirement, and this is a simple API-only application, I chose to use API-key based authentication. There isn't even a UI or API endpoints for user management, so username and password or HTTP basic auth didn't make sense. Also, I didn't get to ask but I assumed that all of the Note CRUD actions would be scoped to the User (e.g. you can't view another User's Notes), and there would be no anonymous usage of the app.


## What I Would Change For A Production System
All of these would be depending on the customer or business need, but here are some ideas to consider:

- I would have added additional testing about auth scoping for actions. There's one representative test in 'GET /index`.
- Depending on production level auth requirements, I would consider JWT or AUTH
- Pagination for /notes, /recent, and /search_by_tag
- Customizable parameters for the window on /recent
- The ability to search for multiple tags in /search_by_tag (I guess that would make it /search_by_tags)
- Rate limiting by user/api_key
- The usual production good stuff - availabilty monitoring, metrics around performance and latency
- Improve error messages so it's not just Ruby Exceptions serialized as JSON (for e.g. /note/:id not found)
- User CRUD outside of the console
- Affordance for rich text for note bodies. Since this is an API, this could just be a contract or convention for e.g. we will properly store Markdown syntax but strip HTML tags, and the client can follow that convention.
- I could keep going on this, but my time is up.
- Add CI and deployment infrastructure
