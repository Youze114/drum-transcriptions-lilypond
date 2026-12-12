\version "2.26.0"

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


gr = #acciaccatura
pr = #parenthesize

% In polyphonic passages, point slurs away from the other voice: voice one's
% slurs hang below its notes, voice two's arch above them.
voiceOneBase = \voiceOne
voiceTwoBase = \voiceTwo
voiceOne = { \voiceOneBase \slurDown }
voiceTwo = { \voiceTwoBase \slurUp }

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

% Slash notation for improvised passages. Written pitches are ignored: notes
% are printed as slashes on the middle line, while rests stay rests.
%   cr4\freeSlash bd4 bd bd |          % stemless, free fill or solo
%   bd8\rhythmicSlash bd bd bd |       % stems and beams, rhythm fixed
%   bd4 bd\stopSlash r8. sn16 4 |
#(define slash-drum-style-table
   (alist->hash-table
    (map (lambda (entry)
           (list (car entry) 'slash #f 0))
         my-drum-style-table)))

freeSlash = #(define-music-function () ()
  #{
    \set drumStyleTable = #slash-drum-style-table
    \override Stem.stencil = ##f
    \override Beam.stencil = ##f
  #})

rhythmicSlash = #(define-music-function () ()
  #{
    \set drumStyleTable = #slash-drum-style-table
    \revert Stem.stencil
    \revert Beam.stencil
  #})

stopSlash = #(define-music-function () ()
  #{
    \unset drumStyleTable
    \revert Stem.stencil
    \revert Beam.stencil
  #})

% Dashed "Fill" / "Solo" brackets over improvised passages, as in Weinberg's
% Guidelines for Drumset Notation. The right end turns down like an ottava
% bracket. Like \accel, attach the start to a note and stop it after the
% passage:
%   \freeSlash bd4\fill bd4 bd bd \stopFill |
%   \rhythmicSlash bd8\solo bd bd bd bd bd bd bd \stopSolo |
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
  property-defaults.fonts.serif = "ly serif"
  property-defaults.fonts.sans = "ly sans serif"
  property-defaults.fonts.typewriter = "ly monospace"

  print-page-number = ##t
  print-first-page-number = ##t
  first-page-number = 1

  bookTitleMarkup = \markup {
    \column {
      % Title
      \fill-line {
        \abs-fontsize #14 \override #'(font-series . semibold) \sans \fromproperty #'header:title
      }
      % Subtitle
      \fill-line {
        \abs-fontsize #10 \override #'(font-series . normal) \fromproperty #'header:subtitle
      }
      % Composer
      \fill-line {
        \null
        \abs-fontsize #9 \italic \fromproperty #'header:composer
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
    \override StaffSymbol.ledger-line-thickness = #'(1.0 . 0)
    drumStyleTable = #(alist->hash-table my-drum-style-table)
  }
  \context {
    \Score
    \override RehearsalMark.font-size = #-2
    rehearsalMarkFormatter = #format-mark-box-letters
    \override MetronomeMark.font-size = #-1
    \override MetronomeMark.font-series = #'bold
    \override InstrumentName.font-size = #-2
    \override SectionLabel.font-size = #-2
    \override TextScript.font-size = #-2
    \override TextSpanner.dash-fraction = #0.5
    \override TextSpanner.dash-period = #1.5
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
