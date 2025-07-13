# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version
3.3.2
* Rails Version
7.2.2

Clone Repo.
cd in to petWatch.
Run: bundle install
Run: rails db:create
Run: rails db:migrate
Run: rails db:seed

For side kiq
brew install redis
brew services start redis


Start rails server: rails server
Start sidekiq: bundle exec sidekiq

There is a postman Collection folder you can import it in Postman and start hitting the requests: 
Pet Watch task.postman_collection.json


