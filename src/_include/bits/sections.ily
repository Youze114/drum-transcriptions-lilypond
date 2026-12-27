% Markup and section-label helpers.
#(define-markup-command (mybox layout props text) (markup?)
  "Draw a box with custom padding and custom thickness around text."
  (interpret-markup layout props
    #{ \markup \override #'((box-padding . 1.0) (thickness . 2.0)) \box { #text } #}))

% Section labels are boxed with \mybox automatically. Use
% \boxedSectionLabel for a label alone, or \sec with a label to emit
% the built-in section division and its boxed label together:
%   \sec "Chorus"
%   \boxedSectionLabel "Chorus"

boxedSectionLabel = #(define-music-function (title) (markup?)
   (_i "Mark the beginning of a named passage with boxed @var{title}.")
   #{ \sectionLabel \markup \mybox { #title } #})

sec = #(define-music-function (title) (markup?)
   (_i "Add a section division and mark its beginning with boxed @var{title}.")
   #{ \section \boxedSectionLabel #title #})
