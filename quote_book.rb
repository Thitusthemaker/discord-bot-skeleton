require_relative "motherlord"

class QuoteBook < Motherlord
  def initialize
    @quotes = []
    @lastqoute =""
  end

  def add(text)
    text = text.strip
    raise ArgumentError, "Ett citat kan inte vara tomt." if text.empty?
    raise ArgumentError, "Det citatet finns redan." if @quotes.include?(text)
    raise ArgumentError, "Ett citat får max ha 200 tecken." if text.length > 200

    @quotes << text
  end

  def random
    while @quotes.length > 1
      a = @quotes.sample
      if a != @lastqoute
        @lastqoute = a
        return a
      end
    end
    @quotes.sample
  end
  def showAll
     array = []
    @quotes.each.with_index(0) {|qoute, index| array << "#{index}: #{qoute} \n" }
    return arrayToDiscordStrings(array)
  end
  def delete(index)
    raise ArgumentError, "Argumentet måste vara ett nummer" if index.to_i.to_s != index
    raise ArgumentError, "Det citatet finns inte." if @quotes[index.to_i] == nil 
    
    @quotes.delete_at(index.to_i)
  end
  def count
    @quotes.length
  end
end