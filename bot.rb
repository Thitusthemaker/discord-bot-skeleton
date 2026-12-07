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

    if attributes.length > 2 
      body = Net::HTTP.get(URI("https://dog.ceo/api/breed/#{attributes[1]}/#{attributes[2]}/images/random"))
      data = JSON.parse(body)["message"]
    elsif attributes.length > 1
      body = Net::HTTP.get(URI("https://dog.ceo/api/breed/#{attributes[1]}/images/random"))
      data = JSON.parse(body)["message"]
    else
      
      body = Net::HTTP.get(URI("https://dog.ceo/api/breeds/image/random"))
      data = JSON.parse(body)["message"]
    end
    
    if data.start_with?("https://") != true
      event.respond("Hittade inte den rasen och varianten")
      event.respond("Här är alla raser jag har")
      event.respond("Ras : variant")
      body = Net::HTTP.get(URI("https://dog.ceo/api/breeds/list/all"))
      data = JSON.parse(body)["message"]

      list = []
      data.each_key {|race| data[race] == [] ? list << "#{race} \n" : data[race].each {|variant| list << "#{race}: #{variant} \n"} }
      msg = ""
      list.each do |item| 
        if (msg + item.to_s).length > 2000 
          event.respond(msg)
          msg = ""
        end
        msg += item
      end
      break
    end
    event.respond(data)
  rescue SocketError
    event.respond("Jag hittade inte mina hundar :(")
  rescue JSON::ParserError
    event.respond("Jag är vilse och råka gå till fel ställe :(")
  end
end

bot.run
