puts "**** Arithmetic Operations on Integer Operands****"
set a 35
set b 80
set var00 [expr $a + $b]
set var01 [expr $a - $b]
set var02 [expr $a * $b]
set var03 [expr $a / $b]
set var04 [expr $a % $b]
puts "A + B = $var00"
puts "A - B = $var01"
puts "A * B = $var02"
puts "A / B = $var03"
puts "A % B = $var04"
puts "**** Arithmetic Operations on Floating Operands****"
set c 35.0
set d 80
set var05 [expr $c + $d]
set var06 [expr $c - $d]
set var07 [expr $c * $d]
set var08 [expr $c / $d]
set var09 [expr $c % $d]; #error
puts "c + d = $var05"
puts "c - d = $var06"
puts "c * d = $var07"
puts "c / d = $var08"
puts "c % d = $var09"
