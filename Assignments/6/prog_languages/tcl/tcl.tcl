#!/usr/bin/env tclsh

puts -nonewline "a = "
flush stdout
gets stdin a
puts -nonewline "b = "
flush stdout
gets stdin b
puts -nonewline "c = "
flush stdout
gets stdin c

set a [expr {double($a)}]
set b [expr {double($b)}]
set c [expr {double($c)}]

if {$a == 0} {
    if {$b == 0} {
        puts [expr {$c != 0 ? "No solution" : "Infinite solutions"}]
    } else {
        set x [expr {- $c / $b}]
        puts "Linear solution: x = $x"
    }
} else {
    set D [expr {$b*$b - 4*$a*$c}]
    if {$D > 0} {
        set x1 [expr {(-$b + sqrt($D)) / (2*$a)}]
        set x2 [expr {(-$b - sqrt($D)) / (2*$a)}]
        puts "Two real solutions: x1 = $x1 , x2 = $x2"
    } elseif {$D == 0} {
        set x [expr {-$b / (2*$a)}]
        puts "One real solution: x = $x"
    } else {
        set real [expr {-$b / (2*$a)}]
        set imag [expr {sqrt(-$D)/(2*$a)}]
        puts "Two complex solutions: x1 = ${real}+${imag}i , x2 = ${real}-${imag}i"
    }
}
