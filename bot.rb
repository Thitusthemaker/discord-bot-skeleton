require "discordrb"
require "net/http"
require "json"
require_relative "quote_book"
require_relative "hund"
require_relative "poll"


token = File.read("token.txt").strip
bot = Discordrb::Bot.new(token: token, intents: [:server_messages])
book = QuoteBook.new
hund = Hund.new
poll = Poll.new

def confirmCommand(command, content)
  return command == content
end

bot.message(content: "!hej") do |event|
  confirmCommand("!hej", event.content)
  event.respond("Hej #{event.user.name}!")
end

bot.message(start_with: "!hund") do |event|
  arg = event.content.split(" ")
  if confirmCommand("!hund", arg[0])
    messages = hund.getImg(arg[1..-1])
    messages.each {|msg| event.respond(msg)}
  end
end

bot.message(start_with: "!citat ny") do |event|
  text = event.content.delete_prefix("!citat ny")
  begin
    book.add(text)
    event.respond("Sparat. Citatboken har #{book.count} citat.")
  rescue ArgumentError => error
    event.respond(error.message)
  end
end

bot.message(content: "!citat") do |event|
  quote = book.random
  if quote
    event.respond(quote)
  else
    event.respond("Citatboken är tom.")
  end
end

bot.message(start_with: "!citat alla") do |event|
  messages = book.showAll
  if messages != [""]
    messages.each {|msg| event.respond(msg)}
  else
    event.respond("Citatboken är tom.")
  end
end

bot.message(start_with: "!citat bort") do |event|
  begin
    book.delete(event.content.delete_prefix("!citat bort "))
    event.respond("Citatet togs bort")
  rescue ArgumentError => error
    event.respond(error.message)
  end
end

bot.message(start_with: "!omröstning") do |event|
  begin
    arg = event.content.delete_prefix("!omröstning").split(";")
    messages = poll.startPoll(arg[0], arg[1..-1])
    messages.each {|msg| event.respond(msg)}
  rescue ArgumentError
    event.respond("För att starta en omröstning krävs en fråga och minst två alternativ.")
    event.respond("Frågan och alternativen ska vara sepererade med ;")
    event.respond("Exempelvis !omröstning Vad ska vi äta?; pizza; tacos; sushi")
  end
end

# bot.message(start_with: "!rösta") do |event|
#   arg = event.content.delete_prefix("!rösta").split(";")
#   begin
#     poll.startPoll(arg[0], arg[1..-1])
#   rescue ArgumentError
#     event.respond("För att starta en omröstning krävs en fråga och minst två alternativ.")
#     event.respond("Frågan och alternativen ska vara sepererade med ;")
#     event.respond("Exempelvis !omröstning Vad ska vi äta?; pizza; tacos; sushi")
#   end
# end
bot.run
