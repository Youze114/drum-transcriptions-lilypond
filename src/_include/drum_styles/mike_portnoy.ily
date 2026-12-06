\version "2.26.0"

edge = \markup { \ekm-char ##xE729 }
bell = \markup { \ekm-char ##xE72A }
bow = \markup { \ekm-char ##xE7FE }
rimClick = \markup { \ekm-char ##xE801 }

#(define my-drum-style-table
  '(
    (bassDrumRight        default  #f -3)
    (bassDrumLeft         default  #f -4)

    (snareDrumMain        default          #f 1)
    (snareDrumSide        harmonic-black   #f 1)
    (snareSideStick       cross            #f 1)
    (snareRimShot         triangle         #f 1)

    (highTom              default  #f 4)
    (highTomRimClick      neomensural    #f 4)
    (highMidTom           default  #f 3)
    (highMidTomRimClick   neomensural    #f 3)
    (lowMidTom            default  #f 2)
    (lowMidTomRimClick    neomensural    #f 2)
    (lowTom               default  #f 0)
    (lowTomRimClick       neomensural    #f 0)
    (highFloorTom         default  #f -1)
    (highFloorTomRimClick neomensural    #f -1)
    (lowFloorTom          default  #f -2)
    (lowFloorTomRimClick  neomensural    #f -2)

    (highOctoban          default    #f 8)
    (highMidOctoban       default    #f 7)
    (lowMidOctoban        default    #f 6)
    (lowOctoban           default    #f 5)

    (hihatNormal          cross    #f 5)
    (hihatClose           cross    stopped 5)
    (hihatOpen            cross    open 5)
    (hihatHalfOpen        cross    halfopen 5)
    (hihatPedal           cross    #f -5)
    (hihatSplash          cross    open -5)

    (rideCymbal           cross    #f 4)
    (rideBell             harmonic-black  #f 4)

    (crashCymbal          cross    #f 6)
    (highSplashCymbal     harmonic #f 8)
    (midSplashCymbal      harmonic #f 7)
    (lowSplashCymbal      harmonic #f 6)
    (chinaCymbal          cross    #f 8)

    (highBellChime        harmonic-black  #f 7)
    (midBellChime         harmonic-black  #f 6)
    (lowBellChime         harmonic-black  #f 5)

    (highStax             xcircle #f 7)
    (midStax              xcircle #f 6)
    (lowStax              xcircle #f 5)

    (cowbell              triangle #f 3)
  )
)

#(define my-drum-pitch-names
  '(
    (bd . bassDrumRight)
    (bdl . bassDrumLeft)

    (sn . snareDrumMain)
    (sns . snareDrumSide)
    (ss . snareSideStick)
    (rs . snareRimShot)

    (th . highTom)
    (thc . highTomRimClick)
    (tmh . highMidTom)
    (tmhc . highMidTomRimClick)
    (tml . lowMidTom)
    (tmlc . lowMidTomRimClick)
    (tl . lowTom)
    (tlc . lowTomRimClick)
    (fth . highFloorTom)
    (fthc . highFloorTomRimClick)
    (ftl . lowFloorTom)
    (ftlc . lowFloorTomRimClick)

    (oh . highOctoban)
    (omh . highMidOctoban)
    (oml . lowMidOctoban)
    (ol . lowOctoban)

    (hh . hihatNormal)
    (hhc . hihatClose)
    (hho . hihatOpen)
    (hhho . hihatHalfOpen)
    (hhp . hihatPedal)
    (hhs . hihatSplash)

    (rd . rideCymbal)
    (rb . rideBell)

    (cr . crashCymbal)
    (sph . highSplashCymbal)
    (spm . midSplashCymbal)
    (spl . lowSplashCymbal)
    (sp . lowSplashCymbal)
    (ch . chinaCymbal)

    (bch . highBellChime)
    (bcm . midBellChime)
    (bcl . lowBellChime)
    (bc . midBellChime)

    (sth . highStax)
    (stm . midStax)
    (stl . lowStax)

    (cb . cowbell)
   )
)

#(set! drumPitchNames my-drum-pitch-names)

drumLegendMusic = \drummode {
  \omit Staff.TimeSignature
  \time 4/4
  bd^"BD"
  bdl^"BD(L)"

  sn^"SD"
  sns^"SD2"
  ss^"Side Stick"
  rs^"Rim Shot"

  <th tmh tml tl>^"TT"
  <fth ftl>^"FT"

  <oh omh oml ol>^"Octobans"

  hh^"HH"
  hhc^"Close"
  hho^"Open"
  hhho^"Half Open"
  hhp^"Pedal"
  hhs^"Splash"

  \break

  rd^"Ride"
  rb^"Ride Bell"

  cr^"Crash"
  ch^"China"

  <sph spm spl>^"Splashes"

  <bch bcm bcl>^"Bell Chimes"

  <sth stm stl>^"Stacks"

  cb^"Cowbell"

  cr^\markup {
      \column {
          \line { \ekm-char ##xE72A "Bell" }
          \line { \ekm-char ##xE729 "Edge" }
          \line { \ekm-char ##xE7FE "Bow" }
      }
  }
  cr-+^"Choke"
  tml^\markup {
      \ekm-char ##xE801 "Rim Click"
  }
}

drumLegend = \new DrumStaff \with {
  \remove "Bar_engraver"
  \magnifyStaff #3/4
  \override TextScript.font-size = #-3
  instrumentName = "Drum Legend"
} {
  \drumLegendMusic
}
