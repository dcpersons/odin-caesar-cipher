def caesar_cipher(str, shift) 
  arr = str.bytes
  shifted_arr = arr.map do |ascii|
    #uppercase letter
    if ascii >= 65 && ascii <= 90 
      if ascii + shift < 65 then ascii + shift + 26
      elsif ascii + shift > 90 then ascii + shift -26
      else ascii + shift
      end
    #lowercase letter
    elsif ascii >= 97 && ascii <= 122
      if ascii + shift < 97 then ascii + shift + 26
      elsif ascii + shift > 122 then ascii + shift - 26
      else ascii + shift
      end
    #nonletter character
    else ascii
    end
  end
  shifted_arr.pack('C*')
end