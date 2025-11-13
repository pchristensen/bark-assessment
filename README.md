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
```
6. Start the server
    - `bin/rails server`


## Design Decisions

## What I Would Change For A Production System



