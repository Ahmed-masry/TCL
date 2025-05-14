puts "****Writing Verilog Block Interface****"
set modname "Up_Down_Counter"
set in_ports "IN Load Up Down CLK"
set in_port_width "4 1 1 1 1"
set out_ports "High Counter Low"
set out_ports_width "1 4 1"

puts "module $modname ( "
foreach inports $in_ports {
	foreach inwidth $in_port_width {
		if {$inwidth == 1} {
			puts "input           $inports,"
		} else {
			puts "input   \[[expr $inwidth-1]:0\]   $inports,"
		}
		set length_in [llength $in_port_width]
		set in_port_width "[lrange $in_port_width 1 [expr $length_in -1] ]"
		break;
    }
}

foreach outports $out_ports {
	foreach outwidth $out_ports_width {
		set length_out [llength $out_ports_width]
		if {$outwidth==1} {
			if {$length_out==1} {
				puts "output          $outports"
			} else {
				puts "output          $outports,"
			}
		} else {
			if {$length_out==1} {
				puts "output  \[[expr $outwidth-1]:0\]   $outports"
			} else {
				puts "output  \[[expr $outwidth-1]:0\]   $outports,"
			}
		}
		set out_ports_width [lrange $out_ports_width 1 [expr $length_out -1 ]]
		break;
		
	}
}
puts ");"