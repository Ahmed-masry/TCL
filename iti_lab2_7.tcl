proc convert { list1 } {
  set result {}
  set length [llength $list1]

  for {set i 0} {$i < $length} {incr i 2} {
    set sublist [list [lindex $list1 $i] [lindex $list1 [expr $i+1]]]
    lappend result $sublist
  }
  return $result
}

set old_list {0 0 1 1 2 2 3 3}
set listOfLists [convert $old_list]

puts $listOfLists  
