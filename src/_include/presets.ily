\version "2.26.0"

ekmFont = "Sebastian"

\include "esmufl.ily"

#(define-markup-command (mybox layout props text) (markup?)
  "Draw a box with custom padding and custom thickness around text."
  (interpret-markup layout props
    #{ \markup \override #'((box-padding . 1.0) (thickness . 2.0)) \box { #text } #}))

#(define my-drum-style-table
  '(
    (bassDrumRight        default  #f -3)
    (bassDrumLeft         default  #f -4)

    (snareDrumMain        default  #f 1)
    (snareDrumSide        circled  #f 1)
    (snareSideStick       cross    #f 1)
    (snareRimShot         slashed  #f 1)

    (highTom              default  #f 4)
    (highTomRimClick      backslashed    #f 4)
    (highMidTom           default  #f 3)
    (highMidTomRimClick   backslashed    #f 3)
    (lowMidTom            default  #f 2)
    (lowMidTomRimClick    backslashed    #f 2)
    (lowTom               default  #f 0)
    (lowTomRimClick       backslashed    #f 0)
    (highFloorTom         default  #f -1)
    (highFloorTomRimClick backslashed    #f -1)
    (lowFloorTom          default  #f -2)
    (lowFloorTomRimClick  backslashed    #f -2)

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
    (rideBell             diamond  #f 4)

    (crashCymbal          cross    #f 6)
    (highSplashCymbal     harmonic #f 8)
    (midSplashCymbal      harmonic #f 7)
    (lowSplashCymbal      harmonic #f 6)
    (chinaCymbal          cross    #f 8)

    (highBellChime        diamond  #f 7)
    (midBellChime         diamond  #f 6)
    (lowBellChime         diamond  #f 5)

    (highStax             withx    #f 7)
    (midStax              withx    #f 6)
    (lowStax              withx    #f 5)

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
    \override Stem.thickness = #0.9
    \override SraffSymbol.thickness = #0.8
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
