proc new_list {old_list} {
puts $old_list
set list1 [lreplace $old_list 1 1 9]
puts $list1
puts [linsert $list1 0 "0"]

}
set my_list {1 2 3 4 }
new_list $my_list 

