set hp [open rtl.txt r+]
set data [read $hp]
set design ""
foreach x $data {
 lappend design $x
}
puts "{$design}"
close $hp