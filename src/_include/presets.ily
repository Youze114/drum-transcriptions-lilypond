\version "2.26.0"

% The score must set drumStyle before including this file, e.g.
%   #(define drumStyle "mike_portnoy")
% Fall back to the default style so this file can also be parsed on its own.
#(define drumStyle
   (if (module-defined? (current-module) 'drumStyle)
       drumStyle
       "mike_portnoy"))

\include "esmufl.ily"
\include #(string-append drumStyle ".ily")

#(define-markup-command (mybox layout props text) (markup?)
  "Draw a box with custom padding and custom thickness around text."
  (interpret-markup layout props
    #{ \markup \override #'((box-padding . 1.0) (thickness . 2.0)) \box { #text } #}))

#(set! drumPitchNames my-drum-pitch-names)

gr = #acciaccatura
pr = #parenthesize

\paper {
  min-systems-per-page = #1
  max-systems-per-page = #9
  % system-system-spacing.minimum-distance = #20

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
    \ekmSmuflOn #'all
    \override StaffSymbol.ledger-line-thickness = #'(1.0 . 0)
    \override Stem.length-fraction = #(magstep 1.2)
    \override Beam.beam-thickness = #0.5
    drumStyleTable = #(alist->hash-table my-drum-style-table)
  }
  \context {
    \Score
    \override RehearsalMark.font-size = #-2
    rehearsalMarkFormatter = #format-mark-box-letters
    \override MetronomeMark.font-size = #-1
    \override InstrumentName.font-size = #-2
    \override SectionLabel.font-size = #-2
    \override TextScript.font-size = #-2
    \override BarNumber.font-shape = #'italic
    \override BarNumber.font-series = #'light
    \numericTimeSignature
  }
}

\include #(string-append drumStyle "_legend.ily")
