\version "2.26.0"

% Portnoy-style drum mapping: notehead/position table, written-pitch aliases,
% and the legend used by \drumLegend.
%
% Pitch aliases are grouped by instrument family. The final letter runs from
% high to low: tt = rack toms (a-d), ft = floor toms (a-b), oc = octobans
% (a-d), sp = splashes (a-c), bc = bell chimes (a-c), st = stacks (a-c).
% Other aliases: sn/snb = main/side snare, ss = side stick, rs = rim shot,
% bd/bdl = right/left bass drum.

% EKM glyphs used in the legend for cymbal bell, edge, bow, and rim click.
edge = \markup { \ekm-char ##xE729 }
bell = \markup { \ekm-char ##xE72A }
bow = \markup { \ekm-char ##xE7FE }
rimClick = \markup { \ekm-char ##xE801 }

% Written drum name -> (notehead style, articulation, staff position).
#(define my-drum-style-table
  '(
    (bassDrumRight        default  #f -3)
    (bassDrumLeft         default  #f -4)

    (snareDrumMain        default          #f 1)
    (snareDrumSide        harmonic-black   #f 1)
    (snareSideStick       cross            #f 1)
    (snareRimShot         triangle         #f 1)

    (highTom              default  #f 4)
    (highMidTom           default  #f 3)
    (lowMidTom            default  #f 2)
    (lowTom               default  #f 0)
    (highFloorTom         default  #f -1)
    (lowFloorTom          default  #f -2)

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

% Short written-pitch aliases -> drum names in the table above.
#(define my-drum-pitch-names
  '(
    (bd . bassDrumRight)
    (bdl . bassDrumLeft)

    (sn . snareDrumMain)
    (snb . snareDrumSide)
    (ss . snareSideStick)
    (rs . snareRimShot)

    (tta . highTom)
    (ttb . highMidTom)
    (ttc . lowMidTom)
    (ttd . lowTom)
    (fta . highFloorTom)
    (ftb . lowFloorTom)

    (oca . highOctoban)
    (ocb . highMidOctoban)
    (occ . lowMidOctoban)
    (ocd . lowOctoban)

    (hh . hihatNormal)
    (hhc . hihatClose)
    (hho . hihatOpen)
    (hhho . hihatHalfOpen)
    (hhp . hihatPedal)
    (hhs . hihatSplash)

    (rd . rideCymbal)
    (rb . rideBell)

    (cr . crashCymbal)
    (spa . highSplashCymbal)
    (spb . midSplashCymbal)
    (spc . lowSplashCymbal)
    (ch . chinaCymbal)

    (bca . highBellChime)
    (bcb . midBellChime)
    (bcc . lowBellChime)

    (sta . highStax)
    (stb . midStax)
    (stc . lowStax)

    (cb . cowbell)
   )
)

#(set! drumPitchNames my-drum-pitch-names)

% One row of the legend. \break keeps the pedal and splash hi-hat on the
% second line of the printed legend.
drumLegendMusic = \drummode {
  \omit Staff.TimeSignature
  \time 4/4
  bd^"BD"
  bdl^"BD(L)"

  sn^"SD"
  snb^"SD2"
  ss^"Side Stick"
  rs^"Rim Shot"

  <tta ttb ttc ttd>^"TT"
  <fta ftb>^"FT"

  <oca ocb occ ocd>^"Octobans"

  hh^"HH"
  hhc^"Close"
  hho^"Open"
  hhho^"Half Open"
  \break
  hhp^"Pedal"
  hhs^"Splash"

  rd^"Ride"
  rb^"Ride Bell"

  cr^"Crash"
  ch^"China"

  <spa spb spc>^"Splashes"

  <bca bcb bcc>^"Bell Chimes"

  <sta stb stc>^"Stacks"

  cb^"Cowbell"

  cr^\markup {
      \column {
          \line { \ekm-char ##xE72A "Bell" }
          \line { \ekm-char ##xE729 "Edge" }
          \line { \ekm-char ##xE7FE "Bow" }
      }
  }
  cr-+^"Choke"
  ttd^\markup {
      \ekm-char ##xE801 "Rim Click"
  }
}

% Standalone legend, placed with \drumLegend in a score.
drumLegend = \new DrumStaff \with {
  \remove "Bar_engraver"
  \magnifyStaff #3/4
  \override TextScript.font-size = #-3
  instrumentName = "Drum Legend "
} {
  \drumLegendMusic
}
