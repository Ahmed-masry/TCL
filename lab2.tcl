puts "**** String Manipulation Lab ****"

set str1 "MahmoudAhmed@gmail.com"
set str2 "MostafaAli@hotmail.com"
puts "The length of str1 is [string length $str1]"
set s1 "[string toupper [string range $str1 0 [expr [string last @ $str1]-1]]]"
puts "$s1"
