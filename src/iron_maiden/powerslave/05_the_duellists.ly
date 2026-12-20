\version "2.26.0"

#(define drumStyle "nicko_mcbrain")
\include "presets.ily"

\header {
  title = "The Duellists"
  subtitle = "Powerslave"
  composer = "Iron Maiden"
  copyright = \markup \center-column {
    "© 1984 Iron Maiden (Holdings) Ltd. All Rights Reserved."
    "Published by Zomba Music Publishers Ltd."
    \italic "This is an unofficial, non-commercial transcription for study purposes."
  }
}

up = \drummode {
  \tempo 4=155
  \time 12/8
  % m0
  \partial 2.
  r4 bd8 \gr{sn8} sn4. |
  %% Intro
  \section "Intro"
  % m1-m14
  \textMark "Ad Lib."
  \repeat percent 7 {
    cr4. <rd sn> rd4. <rd sn>4. |
    rd4. <rd sn> cr8[ r8 8] sn8 cr8 r8 |
  }
  % m15
  rd4. <rd sn> rd <rd sn>8[ r8 \buzz \pr sn] |
  % m16
  sn8\fill 8 8 th8 8 8 ftl fth ftl fth ftl8 8\stopFill |
}
down = \drummode {
  % m0
  s2. |
  %% Intro
  % m1-m2
  \*4{ bd8[ r8 8] r8 8 r8 } |
  % m3-m14
  \*12{ s4. s s s }
  % m15
  bd8[ r8 8] r8 8 r8 bd8[ r8 8] r4. |
  % m16
  hhp4. 4. 4. 4. |
}

\drumLegend
\score {
  \new DrumStaff \with {
    instrumentName = "Drums"
  }
  \drummode {
    <<
      { \new DrumVoice { \voiceOne \up } }
      { \new DrumVoice { \voiceTwo \down } }
    >>
  }
}
