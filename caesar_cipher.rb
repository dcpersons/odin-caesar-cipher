# frozen_string_literal: true

def caesar_cipher(str, shift)
  arr = str.bytes
  shifted_arr = arr.map do |ascii|
    ascii = uppercase(ascii, shift) if ascii >= 65 && ascii <= 90
    ascii = lowercase(ascii, shift) if ascii >= 97 && ascii <= 122
    ascii
  end
  shifted_arr.pack('C*')
end

def uppercase(ascii, shift)
  if ascii + shift < 65 then ascii + shift + 26
  elsif ascii + shift > 90 then ascii + shift - 26
  else ascii + shift
  end
end

def lowercase(ascii, shift)
  if ascii + shift < 97 then ascii + shift + 26
  elsif ascii + shift > 122 then ascii + shift - 26
  else ascii + shift
  end
end
