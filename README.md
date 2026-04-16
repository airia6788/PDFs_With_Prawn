
> routes.rb 
    root 'pages#home' 
$ rails g controller pages home

> pages_controller.rb 
class PagesController < ApplicationController
  def home
  end
  def download
    send_data(Prawn::Document.new)  |> #<Prawn::Document:0x0000000129298cc0>
  end
  def preview
  end
end


$ rails g scaffold post title body:text  
$ rails active_storage:install 
$ rails db:migrate 



# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...
