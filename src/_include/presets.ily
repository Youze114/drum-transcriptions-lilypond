\version "2.26.0"

% Shared presets for every score: music font, page layout, Staff/Score
% defaults, and the notation helpers defined below.
%
% The score must set drumStyle before including this file, e.g.
%   #(define drumStyle "mike_portnoy")
% Fall back to the default style so this file can also be parsed on its own.
#(define drumStyle
   (if (module-defined? (current-module) 'drumStyle)
       drumStyle
       "mike_portnoy"))

ekmFont = "Bravura"
\include "esmufl.ily"

\include #(string-append "drum_styles/" drumStyle ".ily")

#(define-markup-command (mybox layout props text) (markup?)
  "Draw a box with custom padding and custom thickness around text."
  (interpret-markup layout props
    #{ \markup \override #'((box-padding . 1.0) (thickness . 2.0)) \box { #text } #}))

% Section labels are boxed with \mybox automatically. Use
% \boxedSectionLabel for a label alone, or \section with a label to emit
% the built-in section division and its boxed label together:
%   \section "Chorus"
%   \boxedSectionLabel "Chorus"
% \sectionBreak keeps the plain section division available without a label.
sectionBreak = \section

boxedSectionLabel = #(define-music-function (title) (markup?)
   (_i "Mark the beginning of a named passage with boxed @var{title}.")
   #{ \sectionLabel \markup \mybox { #title } #})

section = #(define-music-function (title) (markup?)
   (_i "Add a section division and mark its beginning with boxed @var{title}.")
   #{ \sectionBreak \boxedSectionLabel #title #})

gr = #acciaccatura
pr = #parenthesize

% Buzz roll (closed roll): put Bravura's buzz-roll stem symbol on the notes.
% Use \buzz sn4 for one note, or \buzz { sn4 sn4 } for a group. For the
% conventional three-slash roll, use LilyPond's tremolo syntax, e.g. sn4:32.
buzz = #(define-music-function (music) (ly:music?)
   (_i "Mark @var{music} with the buzz-roll stem symbol.")
   #{ \ekmStem "buzzroll" $music #})

% In polyphonic passages, point slurs away from the other voice: voice one's
% slurs hang below its notes, voice two's arch above them. Revert the Voice
% level rest and stem directions set by \voiceTwo so the Staff-level overrides
% in \freeSlash / \rhythmicSlash can lift them. The DrumStaff layout below
% keeps a DOWN baseline for ordinary passages.
voiceOneBase = \voiceOne
voiceTwoBase = \voiceTwo
voiceOne = { \voiceOneBase \slurDown }
voiceTwo = { \voiceTwoBase \slurUp \revert Rest.direction \revert Stem.direction }

% Dashed tempo-change spanners. Attach the start to a note, then stop it
% where the new tempo is reached:
%   c4\accel d e f \stopAccel
%   c4\rall d e f \stopRall
% Tweak only the text, so TextSpanner's default spacing and any score-wide
% bound-details overrides are preserved.
accel = #(define-music-function () ()
  #{ \tweak TextSpanner.bound-details.left.text
       \markup "accel." \startTextSpan #})
rall = #(define-music-function () ()
  #{ \tweak TextSpanner.bound-details.left.text
       \markup "rall." \startTextSpan #})
stopAccel = #(define-music-function () () #{ \stopTextSpan #})
stopRall = #(define-music-function () () #{ \stopTextSpan #})

% Slash notation for improvised passages has its own drum names, independent
% of the names in drum_styles/. Only two instruments are used: a rhythm
% placeholder printed as a slash on the middle line, and a bass drum kept as a
% normal notehead on the first space above the staff (position 5) at cue size.
% Their written names are added to drumPitchNames without replacing the
% active drum style's aliases.
#(define slash-drum-pitch-names
   '((rhythm . slashRhythm)
     (kick   . slashBassDrum)))

#(set! drumPitchNames
   (append drumPitchNames slash-drum-pitch-names))

#(define slash-drum-style-table
   (alist->hash-table
    '((slashRhythm  slash   #f 0)
      (slashBassDrum default #f 5))))

%   cr4\freeSlash rhythm4 kick4 rhythm kick |       % stemless, free fill or solo
%   rhythm8\rhythmicSlash kick rhythm kick rhythm | % stems and beams, rhythm fixed
%   rhythm4 kick\stopSlash r8. sn16 4 |
%
% Rest and stem directions: the DrumStaff default for both is DOWN, so ordinary
% two-voice passages look unchanged even though \voiceTwo reverts its own
% Rest.direction and Stem.direction. \freeSlash and \rhythmicSlash override both
% Staff directions to UP, so second-voice rests appear above the staff and
% stems point upward while slashing; \stopSlash reverts the overrides back to
% the DOWN defaults. \voiceOne still forces its own rests and stems UP at the
% Voice level.

% Slash noteheads print at normal size; the preserved bass drum notehead is
% cue-sized (font-size -3, like \cueDuring notes).
#(define (slash-note-head::print grob)
   (if (eq? (ly:grob-property grob 'style) 'default)
       (begin
         (ly:grob-set-property! grob 'font-size -3)
         (ly:note-head::print grob))
       (ly:note-head::print grob)))

% Measure counter for free passages. Delimit the passage manually with
% \startMeasureCount / \stopMeasureCount; the DrumStaff below already
% contains the Measure_counter_engraver. The counter is placed below the
% staff, centered under the measure. The engraver counts from the first
% bar of the passage and stores the local number in left-number-text; only
% the 4th, 8th, 12th, ... bar is printed, in serif and parentheses, e.g.
% (4), (8), (12). All other bars return empty-markup and show nothing.
#(define (measure-counter-every-fourth grob)
   (let* ((left (ly:grob-property grob 'left-number-text))
          (count (and (string? left) (string->number left))))
     (if (and count (= 0 (modulo count 4)))
         (make-simple-markup (string-append "(" (number->string count) ")"))
         empty-markup)))

% Percent-repeat counters use the same serif italic style and parentheses as
% MeasureCounter. Single-bar repeats print every 4th repeat count, and two-bar
% repeats print every 2nd repeat count.
#(define (repeat-counter-at-multiple interval grob)
   (let* ((text (ly:grob-property grob 'text))
          (count (and (string? text) (string->number text))))
     (if (and count (= 0 (modulo count interval)))
         (grob-interpret-markup
          grob
          (make-simple-markup (string-append "(" (number->string count) ")")))
         empty-stencil)))

#(define (percent-counter-every-fourth grob)
   (repeat-counter-at-multiple 4 grob))

#(define (double-percent-counter-every-second grob)
   (repeat-counter-at-multiple 2 grob))

freeSlash = #(define-music-function () ()
  #{
    \set Staff.drumStyleTable = #slash-drum-style-table
    \override Staff.NoteHead.stencil = #slash-note-head::print
    \revert Staff.Rest.direction
    \override Staff.Rest.direction = #UP
    \revert Staff.Stem.direction
    \override Staff.Stem.direction = #UP
    \override Stem.stencil = ##f
    \override Beam.stencil = ##f
  #})

rhythmicSlash = #(define-music-function () ()
  #{
    \set Staff.drumStyleTable = #slash-drum-style-table
    \override Staff.NoteHead.stencil = #slash-note-head::print
    \revert Staff.Rest.direction
    \override Staff.Rest.direction = #UP
    \revert Staff.Stem.direction
    \override Staff.Stem.direction = #UP
    \revert Stem.stencil
    \revert Beam.stencil
  #})

stopSlash = #(define-music-function () ()
  #{
    \set Staff.drumStyleTable = #(alist->hash-table my-drum-style-table)
    \revert Staff.NoteHead.stencil
    \revert Staff.Rest.direction
    \revert Staff.Stem.direction
    \revert Stem.stencil
    \revert Beam.stencil
  #})

% Dashed "Fill" / "Solo" brackets over improvised passages, as in Weinberg's
% Guidelines for Drumset Notation. The right end turns down like an ottava
% bracket. Like \accel, attach the start to a note and stop it after the
% passage:
%   \freeSlash rhythm4\fill kick4 rhythm kick \stopFill |
%   \rhythmicSlash rhythm8\solo kick rhythm kick rhythm kick rhythm kick \stopSolo |
fill = #(define-music-function () ()
  #{ \tweak TextSpanner.bound-details.left.text
       \markup "Fill "
     \tweak TextSpanner.bound-details.right.text
       \markup { \draw-line #'(0 . -0.8) }
     \startTextSpan #})
solo = #(define-music-function () ()
  #{ \tweak TextSpanner.bound-details.left.text
       \markup "Solo "
     \tweak TextSpanner.bound-details.right.text
       \markup { \draw-line #'(0 . -0.8) }
     \startTextSpan #})
stopFill = #(define-music-function () () #{ \stopTextSpan #})
stopSolo = #(define-music-function () () #{ \stopTextSpan #})

\paper {
  min-systems-per-page = #1
  max-systems-per-page = #8

  property-defaults.fonts.music = "sebastiano"
  property-defaults.fonts.serif = "ly text"
  property-defaults.fonts.sans = "ly display"
  property-defaults.fonts.typewriter = "ly code"

  print-page-number = ##t
  print-first-page-number = ##t
  first-page-number = 1

  bookTitleMarkup = \markup {
    \column {
      % Title
      \fill-line {
        \abs-fontsize #20 \override #'(font-series . semibold) \sans \fromproperty #'header:title
      }
      % Subtitle
      \fill-line {
        \abs-fontsize #13 \override #'(font-series . normal) \fromproperty #'header:subtitle
      }
      % Composer
      \fill-line {
        \null
        \abs-fontsize #10 \italic \fromproperty #'header:composer
      }
    }
  }

  oddHeaderMarkup = \markup {}

  evenHeaderMarkup = \markup {}

  oddFooterMarkup = \markup {
    \column {
      \fill-line {
        \if \on-first-page {
          \abs-fontsize #8 \override #'(font-series . light) \fromproperty #'header:copyright
        }
      }
      \fill-line {
        \null
        \if \should-print-page-number {
          \abs-fontsize #9 \concat {
            "Page "
            \fromproperty #'page:page-number-string
          }
        }
      }
    }
  }
  evenFooterMarkup = \oddFooterMarkup
}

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
