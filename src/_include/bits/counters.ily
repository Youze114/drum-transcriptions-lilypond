% Measure and percent-repeat counter formatting.
% Measure counter for free passages. Delimit the passage manually with
% \startMeasureCount / \stopMeasureCount; layout.ily already adds the
% Measure_counter_engraver to DrumStaff. The counter is placed below the
% staff, centered under the measure. The engraver counts from the first
% bar of the passage and stores the local number in left-number-text; only
% the 4th, 8th, 12th, ... bar is printed, in serif and parentheses, e.g.
% (4), (8), (12). All other bars return empty-markup and show nothing.
#(define (measure-counter-every-fourth grob)
   (let* ((left (ly:grob-property grob 'left-number-text))
          (count (and (string? left) (string->number left))))
     (if (and count (= 0 (modulo count 4)))
         (make-simple-markup (string-append "(" (number->string count) ")"))
         empty-markup)))

% Percent-repeat counters use the same serif italic style and parentheses as
% MeasureCounter. Single-bar repeats print every 4th repeat count, and two-bar
% repeats print every 2nd repeat count.
#(define (repeat-counter-at-multiple interval grob)
   (let* ((text (ly:grob-property grob 'text))
          (count (and (string? text) (string->number text))))
     (if (and count (= 0 (modulo count interval)))
         (grob-interpret-markup
          grob
          (make-simple-markup (string-append "(" (number->string count) ")")))
         empty-stencil)))

#(define (percent-counter-every-fourth grob)
   (repeat-counter-at-multiple 4 grob))

#(define (double-percent-counter-every-second grob)
   (repeat-counter-at-multiple 2 grob))
