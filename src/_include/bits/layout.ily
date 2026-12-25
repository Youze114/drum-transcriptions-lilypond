% Global Staff/Score defaults and grob overrides.
\layout {
  \context {
    \DrumStaff
    \consists Measure_counter_engraver
    countPercentRepeats = ##t
    \override PercentRepeatCounter.direction = #DOWN
    \override PercentRepeatCounter.stencil = #percent-counter-every-fourth
    \override PercentRepeatCounter.font-encoding = #'latin1
    \override PercentRepeatCounter.font-family = #'serif
    \override PercentRepeatCounter.font-series = #'light
    \override PercentRepeatCounter.font-shape = #'italic
    \override DoublePercentRepeatCounter.direction = #DOWN
    \override DoublePercentRepeatCounter.stencil = #double-percent-counter-every-second
    \override DoublePercentRepeatCounter.font-encoding = #'latin1
    \override DoublePercentRepeatCounter.font-family = #'serif
    \override DoublePercentRepeatCounter.font-series = #'light
    \override DoublePercentRepeatCounter.font-shape = #'italic
    \override MeasureCounter.direction = #DOWN
    \override MeasureCounter.text = #measure-counter-every-fourth
    \override MeasureCounter.font-encoding = #'latin1
    \override MeasureCounter.font-family = #'serif
    \override MeasureCounter.font-series = #'light
    \override MeasureCounter.font-shape = #'italic
    \override StaffSymbol.ledger-line-thickness = #'(1.0 . 0)
    % Baseline rest and stem directions after \voiceTwo reverts their
    % Voice-level directions; \freeSlash / \rhythmicSlash override both to UP.
    \override Rest.direction = #DOWN
    \override Stem.direction = #DOWN
    drumStyleTable = #(alist->hash-table my-drum-style-table)
  }
  \context {
    \Score
    \override RehearsalMark.font-size = #-1
    rehearsalMarkFormatter = #format-mark-box-letters
    \override MetronomeMark.font-series = #'bold
    \override InstrumentName.font-size = #-1
    \override SectionLabel.font-size = #-1
    \override TextMark.font-shape = #'italic
    \override TextMark.font-series = #'light
    \override TextMark.font-size = #-2
    \override TextScript.font-size = #-1
    % Dashed lines for text spanners (accel/rall, Fill/Solo) and dynamic
    % text spanners: period 1.0 staff spaces, half of each period inked.
    \override TextSpanner.dash-period = #1.0
    \override TextSpanner.dash-fraction = #0.5
    \override TextSpanner.font-series = #'light
    \override TextSpanner.font-size = #-2
    \override DynamicTextSpanner.dash-period = #1.0
    \override DynamicTextSpanner.dash-fraction = #0.5
    \override DynamicTextSpanner.font-series = #'light
    \override DynamicTextSpanner.font-size = #-2
    % Bold tuplet numbers; match the tuplet bracket thickness to the ledger
    % lines (1.0 × staff line thickness, set via ledger-line-thickness below).
    \override TupletNumber.font-series = #'bold
    \override TupletBracket.thickness = #1.0
    \override BarNumber.font-shape = #'italic
    \override BarNumber.font-series = #'light
    \override Stem.length-fraction = #(magstep 0.5)
    % \override Beam.beam-thickness = #0.5
    \override Beam.damping = #2
    \override BarLine.hair-thickness = #1.1
    \override Stem.thickness = #1.1
    \numericTimeSignature
  }
}
