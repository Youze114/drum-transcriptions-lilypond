\version "2.26.0"

\include "drum_legend.ily"

\header {
  title = \Title
  subtitle = \Subtitle
  composer = \Artist
  copyright = \Copyright
}

\drumLegend

\score {
  \new DrumStaff \drummode {
    <<
      { \new DrumVoice { \voiceOne \up } }
      { \new DrumVoice { \voiceTwo \down } }
    >>
  }
}
