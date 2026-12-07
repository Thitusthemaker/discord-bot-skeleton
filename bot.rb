require "discordrb"
require "net/http"
require "json"

token = File.read("token.txt").strip
bot = Discordrb::Bot.new(token: token, intents: [:server_messages])

bot.message(content: "!hej") do |event|
  event.respond("Hej #{event.user.name}!")
end

bot.message(start_with: "!hund") do |event|
  attributes = event.content.split(" ")

  begin
    if attributes[0] != "!hund"
      break
    end 

    if attributes.length > 1  #easy to add a more specefic attribute ex !hund poodle black
      body = Net::HTTP.get(URI("https://dog.ceo/api/breed/#{attributes[1]}/images/random"))
      data = JSON.parse(body)

      if data["message"].start_with?("https://") != true
        data["message"] = "Hmm, can not seem to find #{attributes[1]}. Did you spell it correctly?"
      end
      
    else
      body = Net::HTTP.get(URI("https://dog.ceo/api/breeds/image/random"))
      data = JSON.parse(body)  
    end

    event.respond(data["message"])
  rescue SocketError
    event.respond("Hundarna sprang iväg innan jag kunde ta en bild")
  end
end

bot.run
