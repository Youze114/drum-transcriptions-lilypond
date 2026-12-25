% General notation helpers: ornaments, buzz rolls, and two-voice setup.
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
% in \freeSlash / \rhythmicSlash can lift them. layout.ily keeps a DOWN
% baseline for ordinary passages.
voiceOneBase = \voiceOne
voiceTwoBase = \voiceTwo
voiceOne = { \voiceOneBase \slurDown }
voiceTwo = { \voiceTwoBase \slurUp \revert Rest.direction \revert Stem.direction }
