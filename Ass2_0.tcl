puts "****Assignment 2.0****"
set cities [list cairo alexandria damietta\
				 dakahlia faiyum sohag aswan]
				 
set Cities_New ""
foreach x $cities {
regsub [string index $x 0] $x [string toupper [string index $x 0]] New
lappend Cities_New "$New"
lappend Cities_New \n
}
				 
puts "$Cities_New"
