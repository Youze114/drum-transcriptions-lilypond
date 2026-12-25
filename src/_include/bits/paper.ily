% Page layout and header/footer markup.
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
