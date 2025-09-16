require 'sinatra'
require 'securerandom'

RECIPES = []

get '/' do
  <<-HTML
  <h1>Recipe Blog</h1>
  <form action="/add" method="post">
    <label>Title: <input name="title"></label><br>
    <label>Ingredients: <textarea name="ingredients"></textarea></label><br>
    <label>Instructions: <textarea name="instructions"></textarea></label><br>
    <input type="submit" value="Post Recipe">
  </form>
  <hr>
  <h2>Recipes</h2>
  <ul>
    #{RECIPES.reverse.map { |r|
      "<li><b>#{r[:title]}</b><br><i>Ingredients:</i><br>#{r[:ingredients].gsub("\n","<br>")}<br><i>Instructions:</i><br>#{r[:instructions].gsub("\n","<br>")}</li>"
    }.join("<hr>")}
  </ul>
  HTML
end

post '/add' do
  RECIPES << { id: SecureRandom.hex(4), title: params[:title], ingredients: params[:ingredients], instructions: params[:instructions] }
  redirect '/'
end