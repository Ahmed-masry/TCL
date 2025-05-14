puts "**** File I/O & Regsub Lab****"
set hp [open interface.txt r]
set data [read $hp]
set hp1 [open tb.txt w+]
regsub -all "input" $data "reg" data   
regsub -all "output" $data "wire" data   
puts "$data"
set in_list  [list IN\
				   Load\
				   Up\
				   Down\
				   CLK  ]
set out_list [list High\
                   Counter\
				   Low  ]
foreach x1 $in_list {
regsub "$x1" $data "i_$x1" data
}
foreach x2 $out_list {
regsub "$x2" $data "o_$x2" data
}
puts $hp1 $data			   
close $hp1
close $hp