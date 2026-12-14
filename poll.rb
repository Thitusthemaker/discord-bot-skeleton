require_relative "motherlord"

class Poll < Motherlord
  def initialize()
    @pollActive = false
    @question = ""
    @alternatives = []
  end
  def startPoll(question, arg)
    raise ArgumentError, "Question cannot be null" if question == ""
    raise ArgumentError, "Minst två alternativ" if arg.length < 2
    raise ArgumentError, "Minst två alternativ" if arg.length < 2
    if @pollActive 
      return "En röstning pågår redan, kör !avsluta för att kunna starta en ny!"
    end
    @question = question
    @alternatives = arg
    @pollActive = true
    print()
  end
  def vote()
  end
  def print()
    array = ["*********    #{@question}    *********"]
    @alternatives.each.with_index(1) {|alt, idx| array << "#{idx}: #{alt}"}
    return arrayToDiscordStrings(array)
  end
end


