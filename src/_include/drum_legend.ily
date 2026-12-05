\version "2.26.0"

drumLegendMusic = \drummode {
  \omit Staff.TimeSignature
  \time 4/4
  bd^"BD"
  bdl^"BD(L)"

  sn^"SD"
  sns^"SD2"
  ss^"Side Stick"
  rs^"Rim Shot"

  th^"TT1"
  tmh^"TT2"
  tml^"TT3"
  tl^"TT4"
  fth^"FT1"
  ftl^"FT2"

  <oh omh oml ol>^"Octobans"
  \break
  hh^"HH"
  hhc^"Close"
  hho^"Open"
  hhho^"Half Open"
  hhp^"Pedal"
  hhs^"Splash"

  rd^"Ride"
  rb^"Ride Bell"

  cr^"Crash"
  ch^"China"

  <sph spm spl>^"Splashes"

  <bch bcm bcl>^"Bell Chime"

  <sth stm stl>^"Stacks"

  cb^"Cowbell"
}

drumLegend = \new DrumStaff \with {
  \remove "Bar_engraver"
  \magnifyStaff #3/4
  \override TextScript.font-size = #-3
  instrumentName = "Drum Legend"
} {
  \drumLegendMusic
}
