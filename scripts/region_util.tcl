# ------------------------------------------------------------
# region_util.tcl : クロックリージョンごとのリソース使用率
#   使い方: Implemented Design を開いた状態で
#           source C:/Xilinx/Vivado_project/H/scripts/region_util.tcl
#           report_region_util            ;# 画面に表示
#           report_region_util out.txt    ;# ファイルにも保存
# ------------------------------------------------------------
proc ru_pct {u t} {
  if {$t == 0} { return "   -  " }
  return [format "%5.1f%%" [expr {100.0 * $u / $t}]]
}

proc report_region_util {{file ""}} {
  set lines {}
  lappend lines [format "%-6s | %-19s | %-21s | %-21s | %-17s | %-15s" \
      Region "Slice used/all" "LUT used/all" "FF used/all" "RAMB36 used/all" "DSP used/all"]
  lappend lines [string repeat - 112]

  foreach r [lsort [get_clock_regions]] {
    set slices [get_sites -quiet -of_objects $r -filter {NAME =~ SLICE_*}]
    set rambs  [get_sites -quiet -of_objects $r -filter {NAME =~ RAMB36_*}]
    set dsps   [get_sites -quiet -of_objects $r -filter {NAME =~ DSP48_*}]

    # Slice
    set s_all  [llength $slices]
    set s_used [llength [filter -quiet $slices IS_USED]]

    # LUT / FF は BEL 単位で数える (6LUT と 5LUT の組で LUT 1個、FF は 8個/Slice)
    set lut_bels [get_bels -quiet -of_objects $slices -filter {NAME =~ *6LUT}]
    set l_all  [llength $lut_bels]
    set l_used 0
    foreach b $lut_bels {
      if {[get_property IS_USED $b]} { incr l_used; continue }
      # 6LUT が空でも 5LUT が使われていれば使用中とみなす
      set b5 [get_bels -quiet [string map {6LUT 5LUT} $b]]
      if {$b5 ne "" && [get_property IS_USED $b5]} { incr l_used }
    }
    set ff_bels [get_bels -quiet -of_objects $slices -filter {TYPE =~ *FF* || TYPE =~ *REG*}]
    set f_all  [llength $ff_bels]
    set f_used [llength [filter -quiet $ff_bels IS_USED]]

    # RAMB36 タイル (RAMB18 を半分だけ使っている場合も「使用中」に数える)
    set b_all [llength $rambs]
    set b_used 0
    foreach s $rambs {
      if {[get_property IS_USED $s]} { incr b_used; continue }
      regexp {RAMB36_X(\d+)Y(\d+)} $s -> x y
      foreach k [list [expr {2*$y}] [expr {2*$y+1}]] {
        set s18 [get_sites -quiet "RAMB18_X${x}Y$k"]
        if {$s18 ne "" && [get_property IS_USED $s18]} { incr b_used; break }
      }
    }

    # DSP
    set d_all  [llength $dsps]
    set d_used [llength [filter -quiet $dsps IS_USED]]

    lappend lines [format "%-6s | %5d/%5d %s | %6d/%6d %s | %6d/%6d %s | %3d/%3d %s | %3d/%3d %s" \
        $r $s_used $s_all [ru_pct $s_used $s_all] \
           $l_used $l_all [ru_pct $l_used $l_all] \
           $f_used $f_all [ru_pct $f_used $f_all] \
           $b_used $b_all [ru_pct $b_used $b_all] \
           $d_used $d_all [ru_pct $d_used $d_all]]
  }

  set text [join $lines "\n"]
  puts $text
  if {$file ne ""} {
    set fp [open $file w]; puts $fp $text; close $fp
    puts "INFO: saved to $file"
  }
}
