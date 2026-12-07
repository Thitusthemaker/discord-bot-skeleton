class QuoteBook
  def initialize
    @quotes = []
    @lastqoute =""
  end

  def add(text)
    text = text.strip
    raise ArgumentError, "Ett citat kan inte vara tomt." if text.empty?
    raise ArgumentError, "Det citatet finns redan." if @quotes.include?(text)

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

  def count
    @quotes.length
  end
end