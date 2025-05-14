set file_name [open "report.txt.txt" r]
set file_data [read $file_name]
set file_writing [open "setup_and_slack_report.txt" w] 
set line_count 0
foreach line [split $file_data \n] {
	 incr line_count
     if {[string match *setup* $line] || [string match *slack* $line]} {
        puts $file_writing "$line_count: $line"
    }
}
close $file_name
close $file_writing
