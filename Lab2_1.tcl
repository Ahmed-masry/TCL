proc avg {a} {
 upvar $a array 
 set ar_s [array size array]
 set list "[array names array]"
 set res 0;
 foreach x $list {
 set res "[expr $res +$array($x)]"
 }
 return "[expr $res/$ar_s]"
}

puts " **** Arrays & Procedures **** "
array set Mohamed { waves 70 Electronics 85 control 65 comm 78 math 60 digital 100 tcl 100 verilog 100}
array set Ahmed { waves 66 Electronics 80 control 88 comm 69 }
array set Mostafa { waves 72 Electronics 77 control 70 comm 88 }

set Mohamed_GPA "[avg Mohamed]"
puts "Mohamed Accumulative GPA is $Mohamed_GPA %"
set Ahmed_GPA "[avg Ahmed]"
puts "Ahmed Accumulative GPA is $Ahmed_GPA %"
set Mostafa_GPA "[avg Mostafa]"
puts "Mostafa Accumulative GPA is $Mostafa_GPA %"
