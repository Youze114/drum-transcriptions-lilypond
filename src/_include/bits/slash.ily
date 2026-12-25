% Slash notation for improvised passages.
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
