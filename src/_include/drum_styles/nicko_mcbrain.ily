\version "2.26.0"

% Nicko McBrain-style drum mapping: notehead/position table, written-pitch
% aliases, and the legend used by \drumLegend.
%
% Pitch aliases: bd/bdl = right/left bass drum, sn = main snare, ss = side
% stick, rs = rim shot, th/tmh/tml/tl = high/high-mid/low-mid/low rack tom,
% fth/ftl = floor toms, sp = splash, cb = cowbell. This style has a single
% splash and no octobans, bell chimes, or stacks.

% Written drum name -> (notehead style, articulation, staff position).
#(define my-drum-style-table
  '(
    (bassDrumRight        default  #f -3)
    (bassDrumLeft         default  #f -4)

    (snareDrumMain        default          #f 1)
    (snareSideStick       cross            #f 1)
    (snareRimShot         triangle         #f 1)

    (highTom              default  #f 4)
    (highMidTom           default  #f 3)
    (lowMidTom            default  #f 2)
    (lowTom               default  #f 0)
    (highFloorTom         default  #f -1)
    (lowFloorTom          default  #f -2)

    (hihatNormal          cross    #f 5)
    (hihatClose           cross    stopped 5)
    (hihatOpen            cross    open 5)
    (hihatHalfOpen        cross    halfopen 5)
    (hihatPedal           cross    #f -5)
    (hihatSplash          cross    open -5)

    (rideCymbal           cross    #f 4)
    (rideBell             harmonic-black  #f 4)

    (crashCymbal          cross    #f 6)
    (splashCymbal      harmonic #f 6)
    (chinaCymbal          cross    #f 8)

    (cowbell              triangle #f 3)
  )
)

% Short written-pitch aliases -> drum names in the table above.
#(define my-drum-pitch-names
  '(
    (bd . bassDrumRight)
    (bdl . bassDrumLeft)

    (sn . snareDrumMain)
    (ss . snareSideStick)
    (rs . snareRimShot)

    (th . highTom)
    (tmh . highMidTom)
    (tml . lowMidTom)
    (tl . lowTom)
    (fth . highFloorTom)
    (ftl . lowFloorTom)

    (hh . hihatNormal)
    (hhc . hihatClose)
    (hho . hihatOpen)
    (hhho . hihatHalfOpen)
    (hhp . hihatPedal)
    (hhs . hihatSplash)

    (rd . rideCymbal)
    (rb . rideBell)

    (cr . crashCymbal)
    (sp . splashCymbal)
    (ch . chinaCymbal)

    (cb . cowbell)
   )
)

#(set! drumPitchNames my-drum-pitch-names)

% One row of the legend.
drumLegendMusic = \drummode {
  \omit Staff.TimeSignature
  \time 4/4
  bd^"BD"
  bdl^"BD(L)"

  sn^"SD"
  ss^"Side Stick"
  rs^"Rim Shot"

  <th tmh tml tl>^"TT"
  <fth ftl>^"FT"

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

  sp^"Splash"

  cb^"Cowbell"
}

% Standalone legend, placed with \drumLegend in a score.
drumLegend = \score {
  \new DrumStaff \with {
    drumStyleTable = #(alist->hash-table my-drum-style-table)
    instrumentName = "Drum Legend "
    \remove "Bar_engraver"
    \override TextScript.font-size = #-3
    \magnifyStaff #3/4
  } {
    \drumLegendMusic
  } \layout {
    ragged-right = ##f
    ragged-last = ##f
  }
}
