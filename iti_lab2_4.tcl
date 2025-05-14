set str "dic intake 43"
set my_list {DIC Intake 43}
set new_list [split  $str]
puts $new_list
set reversed [lreverse $my_list ]
set new_str  [join $reversed ""]
puts $new_str
puts $reversed
