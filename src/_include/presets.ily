\version "2.26.0"

% Shared presets for every score. The modules live in bits/ and are included
% here in dependency order.
%
% The score must set drumStyle before including this file, e.g.
%   #(define drumStyle "mike_portnoy")
\include "bits/setup.ily"
\include "bits/sections.ily"
\include "bits/notation.ily"
\include "bits/spanners.ily"
\include "bits/slash.ily"
\include "bits/counters.ily"
\include "bits/paper.ily"
\include "bits/layout.ily"
