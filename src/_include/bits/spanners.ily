% Dashed text spanners for tempo changes and Fill/Solo brackets.
% Dashed tempo-change spanners. Attach the start to a note, then stop it
% where the new tempo is reached:
%   c4\accel d e f \saccel
%   c4\rall d e f \srall
% Tweak only the text, so TextSpanner's default spacing and any score-wide
% bound-details overrides are preserved.
accel = #(define-music-function () ()
  #{ \tweak TextSpanner.bound-details.left.text
       \markup "accel." \startTextSpan #})
rall = #(define-music-function () ()
  #{ \tweak TextSpanner.bound-details.left.text
       \markup "rall." \startTextSpan #})
saccel = #(define-music-function () () #{ \stopTextSpan #})
srall = #(define-music-function () () #{ \stopTextSpan #})

% Dashed "Fill" / "Solo" brackets over improvised passages, as in Weinberg's
% Guidelines for Drumset Notation. The right end turns down like an ottava
% bracket. Like \accel, attach the start to a note and stop it after the
% passage:
%   \fsl rh4\fill k4 rh k \sfill |
%   \rsl rh8\solo k rh k rh k rh k \ssolo |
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
sfill = #(define-music-function () () #{ \stopTextSpan #})
ssolo = #(define-music-function () () #{ \stopTextSpan #})
