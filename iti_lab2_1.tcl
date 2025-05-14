set name1 "Samy"
set name2 "Sayed"
puts [string compare $name1 $name2]
  #################################################
 if {$name1 > $name2} {
 
 puts "1>2"
 
 } elseif {$name1 < $name2} {
 
 puts "1<2"
 } else {
 
  puts "1=2"
 
 }