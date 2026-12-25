% Shared setup: fall back when no drum style was selected, load SMuFL
% glyph helpers, then load the selected drum style.
% The score must set drumStyle before including presets.ily, e.g.
%   #(define drumStyle "mike_portnoy")
% Fall back to the default style so this file can also be parsed on its own.
#(define drumStyle
   (if (module-defined? (current-module) 'drumStyle)
       drumStyle
       "mike_portnoy"))

ekmFont = "Bravura"
\include "esmufl.ily"

\include #(string-append "drum_styles/" drumStyle ".ily")
