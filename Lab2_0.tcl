puts "**** List Operations Lab****"
set lst0 [list Jan Mar April May]
set lst1 {June July August}
puts "$lst0"
puts "$lst1"
set len0 "[llength $lst0]"
puts "Length of lst0 :[llength $lst0]"
puts "Third item of lst1 :[lindex $lst1 2]"
if ([lsearch $lst1 oct]>0) {
puts "Oct is existed in the list"
} else {
puts "Oct not existed in the list"
}
set lst0 "[linsert $lst0 1 Feb]"
puts "$lst0"
lappend lst1 Sep Oct Nov Dec
puts "$lst1"
set lst2 "[concat $lst0 $lst1]"
set len2 "[llength $lst2]"
#puts ""
puts "[join [lrange $lst2 0 $len2] ", "] "
for {set a 0} {$a<=$len0 } {incr a} {
puts "[string toupper "[lindex $lst0 $a]"]"
}
foreach x $lst1 {
puts "[string tolower $x]"
}