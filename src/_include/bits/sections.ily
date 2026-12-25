% Markup and section-label helpers.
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
