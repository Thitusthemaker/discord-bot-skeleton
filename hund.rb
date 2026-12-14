require "net/http"
require "json"
require_relative "motherlord"
class Hund < Motherlord
  def initialize()
  end
  def getImg(arg) #retuns array with strings in
    begin
      if arg.length == 2
        body = Net::HTTP.get(URI("https://dog.ceo/api/breed/#{arg[0]}/#{arg[1]}/images/random"))
      elsif arg.length == 1
        body = Net::HTTP.get(URI("https://dog.ceo/api/breed/#{arg[0]}/images/random"))
      elsif arg.length == 0
        body = Net::HTTP.get(URI("https://dog.ceo/api/breeds/image/random"))
      end
      data = JSON.parse(body)["message"]

      if validLink(data)
        return [data] # always return array
      else
        types = getTypes()
        messages = arrayToDiscordStrings(types)
        messages.insert(0,"Hittade inte den rasen och varianten")
        messages.insert(1,"Här är alla raser jag har")
        messages.insert(2,"Ras : variant")
        return messages
      end
    # Error handeling
    rescue SocketError
      return ["Jag hittade inte mina hundar :("]
    rescue JSON::ParserError
      return ["Jag är vilse och råka gå till fel ställe :("]
    end
  end

  def validLink(link)
    return link.start_with?("https://")
  end

  def getTypes()
    body = Net::HTTP.get(URI("https://dog.ceo/api/breeds/list/all"))
    data = JSON.parse(body)["message"]
    types = []
    data.each_key {|race| data[race] == [] ? types << "#{race} \n" : data[race].each {|variant| types << "#{race}: #{variant} \n"} }
    return types
  end
end