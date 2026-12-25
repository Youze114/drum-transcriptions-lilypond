% Dashed text spanners for tempo changes and Fill/Solo brackets.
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
