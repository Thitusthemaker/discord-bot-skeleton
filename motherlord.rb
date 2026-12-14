class Motherlord 
  def initialize()
  end
  def arrayToDiscordStrings(array)
    batch = []
    msg = ""
    array.each do |item| 
        if (msg + item.to_s).length > 2000 
          batch << msg 
          msg = ""
        end
        msg += item
    end
    batch << msg
    return batch
  end
end