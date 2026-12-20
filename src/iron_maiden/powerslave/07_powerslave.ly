\version "2.26.0"

#(define drumStyle "nicko_mcbrain")
\include "presets.ily"

\header {
    title = "Powerslave"
    subtitle = "Powerslave"
    composer = "Iron Maiden"
    copyright = \markup \center-column {
      "© 1984 Iron Maiden (Holdings) Ltd. All Rights Reserved."
      "Published by Zomba Music Publishers Ltd."
      \italic "This is an unofficial, non-commercial transcription for study purposes."
    }
}

up = \drummode {
  \time 4/4
  \set Timing.beamExceptions = #'()
  \tempo 4=128
  % m1
  th16 th:32 th th tmh tmh tml tml
  tml tml:32 tml tml tl tl fth fth |
  \section

  %% Intro
  \sectionLabel \markup \mybox { "Intro" }
  % m2
  ch8 hh <hh sn> hho hh hh <hh sn> hh |
  % m3
  hh hh <hh sn> hho hh16 sn16 hh8 <hh sn> hh |
  % m4
  hh hh <hh sn> hho hh hh <hh sn> hh |
  % m5
  hho hho <cr sn> <cr sn> hho hho <cr sn> <cr sn> |
  \section

  %% Verse
  \sectionLabel \markup \mybox { "Verse" }
  % m6
  cr hh <hh sn> hho hh hh <hh sn> hh |
  % m7
  hh hh <hh sn> hho hh16 sn hh8 <hh sn> hh |
  % m8
  hh hh <hh sn> hho hh hh <hh sn> hh |
  % m9
  hho hho <cr sn> <cr sn> hho hho <cr sn> <cr sn> |
  % m10
  cr hh <hh sn> hho hh hh <hh sn> hh |
  % m11
  hh hh <hh sn> hho hh16 sn hh8 <hh sn> hh |
  % m12
  hh hh <hh sn> hho hh hh <hh sn> hh |
  % m13
  hh hh <hho sn> <hho sn> hh hh <cr sn> <cr sn> |
  % m14
  cr hh <hh sn> hho hh hh <hh sn> hh |
  % m15
  hh hh <hh sn> hho hh hh <hh sn> hh |
  % m16
  hh hh <hh sn> hho hh hh <hh sn> hh |
  % m17
  hh hh <hho sn> <hho sn> hh hh <cr sn> <cr sn> |
  % m18
  cr hh <hh sn> hho hh hh <hh sn> hh |
  % m19
  hh hh <hh sn> hho hh16 sn16 hh8 <hh sn> hh |
  % m20
  hh hh <hh sn> hho hh hh <hh sn> hh |
  % m21
  hho \*2 sn16:32 sn sn-> sn-> tmh \*4 tml16 \*2 tl16 \*2 fth16 |
  \section

  %% Pre-Chorus
  \sectionLabel \markup \mybox { "Pre-Chorus" }
  % m22
  ch4 <rd sn> rd <cr sn> |
  % m23
  cr <rd sn>8 sn rd4 <rd sn>16 \pr sn8. |
  % m24
  cr4 <rd sn> rd <cr sn> |
  % m25
  cr <rd sn>8 sn rd4 sn8 rd |
  % m26
  cr4 <rd sn> rd <cr sn> |
  % m27
  cr <rd sn>8 sn rd4 <rd sn>16 \pr sn8. |
  % m28
  cr4 <rd sn> rd <cr sn> |
  % m29
  cr8 th16 16 r tmh tmh \pr sn sn tmh tml tml tl tl fth fth |
  \section

  %% Chorus
  \sectionLabel \markup \mybox { "Chorus" }
  % m30
  cr8 rd <rd sn> rd rd8 8 <rd sn> rd |
  % m31
  cr rd <rd sn> rd cr rd <rd sn> rd |
  % m32
  cr rd <rd sn> rd rd8 8 <rd sn> rd |
  % m33
  rd rd \*3{ <rd sn> rd } |
  % m34
  cr8 rd <rd sn> rd rd rd <rd sn> rd |
  % m35
  \*2{ cr rd <rd sn> rd } |
  % m36
  cr rd <rd sn> rd rd8 8 <rd sn> rd |
  % m37
  rd rd \*2{ <rd sn> rd } <rd sn> sn16 16 |
  % m38
  cr8 rd <rd sn> rd rd8 8 <rd sn> rd |
  % m39
  \*2{ cr rd <rd sn> rd } |
  % m40
  cr rd <rd sn> rd rd8 8 <rd sn> rd |
  % m41
  rd rd \*2{ <rd sn> rd } <rd sn> sn16 16 |
  % m42
  cr8 rd <rd sn> rd rd rd <rd sn> rd |
  % m43
  \*2{ cr rd <rd sn> rd } |
  % m44
  cr rd <rd sn> rd rd8 8 <rd sn> rd |
  % m45
  rd8 sn16 16 sn16 16 16 tmh tml tml tml8 <sn fth>8 fth16 fth |
  \section

  %% Interlude
  \sectionLabel \markup \mybox { "Interlude" }
  % m46
  ch8 hh <hh sn> hh hh hh <hh sn>16 hho8. |
  % m47
  hh8 hh <hh sn> hho hh hh <hh sn> hh |
  % m48
  hh hh <hh sn> hho hh hh <hh sn> hh |
  % m49
  hho sn16:32 sn:32 sn \*3 tmh \*4 tml fth4 |
  \section

  %% Verse
  \sectionLabel \markup \mybox { "Verse" }
  % m50
  ch8 hh <hh sn> hho hh hh <hh sn> hh |
  % m51
  hh hh <hh sn> hho hh hh <hh sn> hh |
  % m52
  hh hh <hh sn> hho hh hh <hh sn> hh |
  % m53
  hh hh \*2 <hho sn> hh hh \*2 <cr sn> |
  % m54
  cr hh <hh sn> hho hh hh <hh sn> hh |
  % m55
  hh hh <hh sn> hho hh hh <hh sn> hh |
  % m56
  hh hh <hh sn> hho hh hh <hh sn> hh |
  % m57
  \*2 { hh hh <hho sn> <hho sn> } |
  % m58
  cr hh <hh sn> hho hh hh <hh sn> hh |
  % m59
  hh hh <hh sn> hho hh16 sn hh8 <hh sn> hh |
  % m60
  hh hh <hh sn> hho hh hh <hh sn> hh |
  % m61
  hh hh \*2 <hho sn> hh hh hh16 sn sn8 |
  % m62
  cr hh <hh sn> hho hh hh <hh sn> hh |
  % m63
  hh hh <hh sn> hho hh hh <hh sn> hh |
  % m64
  hh hh <hh sn> hho hh hh sn16 hho8. |
  % m65
  hho8 hho <hho sn> \*2 sn16 sn tmh \*2 tml tl8 fth |
  \section

  %% Pre-Chorus
  \sectionLabel \markup \mybox { "Pre-Chorus" }
  % m66
  cr4 <cr sn> rd <cr sn> |
  % m67
  cr <rd sn>8 sn rd4 <rd sn>16 \pr sn8. |
  % m68
  cr4 <rd sn> rd <rd sn> |
  % m69
  cr <rd sn>8. fth32 32 r4 <cr sn> |
  % m70
  rd8 8 <rd sn>8 rd8 8 8 <cr sn>4 |
  % m71
  cr <rd sn> rd <cr sn>16 \pr sn8. |
  % m72
  rd8 8 <rd sn>8 rd8 8 8 <ch sn>4 |
  % m73
  rd8 sn r16 sn8. tmh16 8. \gr sn8 sn4 |
  \section

  %% Chorus
  \sectionLabel \markup \mybox { "Chorus" }
  % m74
  cr8 rd <rd sn> rd rd rd <rd sn> rd |
  % m75
  \*2 { cr rd <rd sn> rd } |
  % m76
  cr rd <rd sn> rd rd rd <rd sn> rd |
  % m77
  rd rd \*2 { <rd sn> rd } <rd sn> rd16 16 |
  % m78
  cr8 rd <rd sn> rd rd rd <rd sn> rd16 16 |
  % m79
  cr8 rd <rd sn> rd cr rd <rd sn> rd16 16 |
  % m80
  cr8 rd <rd sn> rd rd rd <rd sn> rd |
  % m81
  rd8 8 \*2 { <rd sn> rd } <rd sn> sn16 16 |
  % m82
  cr8 rd <rd sn> rd rd rd <rd sn> rd16 16 |
  % m83
  \*2 { cr8 rd <rd sn> rd16 16 } |
  % m84
  cr8 rd <rd sn> rd rd rd <rd sn> rd |
  % m85
  rd8 8 \*2 { <rd sn> rd } <rd sn> sn |
  % m86
  cr8 rd <rd sn> rd rd rd <rd sn> rd |
  % m87
  \*2 { cr8 rd <rd sn> rd16 16 } |
  % m88
  cr8 rd <rd sn> rd rd rd <rd sn> rd |
  % m89
  rb sn r16 sn sn8 tml16 16 tl16 16 fth16 16 ftl 16 16 |
  \section

  %% Guitar Solo 1
  \sectionLabel \markup \mybox { "Guitar Solo 1" }
  % m90
  <ch bd>4 hh4 4 4 |
  % m91
  4 hho <cr bd>4 4 |
  % m92
  <cr bd>8 hh hho4 hh8 8 hho4 |
  % m93
  hh8 8 hho4 hh8 8 <cr bd>4
  % m94
  <cr bd>8 hh8 hho4 hh8 8 hho4 |
  % m95
  \*2 { hh8 8 hho4 } |
  % m96
  <cr bd>8 hh hho4 hh8 8 hho4 |
  % m97
  hh8 8 hho4 hh8 8 <cr bd>4 |
  % m98
  <cr bd>8 hh hho4 hh8 8 hho4 |
  % m99
  hh8 8 hho4 <cr bd>4 4 |
  % m100
  <cr bd>8 hh hho4 hh8 8 hho4 |
  % m101
  hh8 8 hho4 hh8 8 <cr bd>4 |
  % m102
  <cr bd>8 hh hho4 hh8 8 hho4 |
  % m103
  \*2 { hh8 8 hho4 } |
  % m104
  <cr bd>8 hh hho4 hh8 8 hho4 |
  % m105
  hh8 8 hho4 <cr bd>8 hh <cr bd>4 |
  % m106
  <cr bd>8 hh hho4 hh8 8 hho8 \tuplet 3/2 { tmh16 16 16 } |
  % m107
  bd8 8 \gr sn8 8 tml16 16 tl8 8 <fth ftl bd>4 |
  % m108
  ch8 rd8 8 8 <rd sn> rd8 8 8 |
  % m109
  rd8 8 8 8 <rd sn> rd16 16 8 16 16 |
  % m110
  rd8 8 8 8 <rd sn> rd8 8 8 |
  % m111
  <rd sn>8 8 rd8 8 rb fth16 16 r8 cr |
  % m112
  cr rd8 8 8 <rd sn> rd8 8 8 |
  % m113
  rd8 8 8 8 <rd sn> rd8 8 8 |
  % m114
  <cr sn> rd8 8 <cr sn> rd8 8 <cr sn>4 |
  % m115
  r8 <cr sn> r4 <cr sn>8 fth16 16 8 cr |
  % m116
  cr rd8 8 8 <rd sn> rd8 8 8 |
  % m117
  rd8 8 8 8 <rd sn> rd16 16 8 8 |
  % m118
  cr rd8 8 8 <rd sn> rd8 8 8 |
  % m119
  <rd sn> sn rd fth16 16 bd8 8 <cr sn>4 |
  % m120
  cr8 rd8 8 8 <rd sn> rd8 8 8 |
  % m121
  rd8 8 8 8 <rd sn> rd <rd sn>4 |
  % m122
  <ch sn>8 <sn fth>8\< 8 8 8 8 8 8 |
  % m123
  8\accel 8 8 8 4 \gr sn8 4\!\stopAccel |
  \section

  %% Guitar Solo 2
  \tempo 4=170
  \sectionLabel \markup \mybox { "Guitar Solo 2" }
  % m124
  cr8 hho <hho sn>hho8 8 8 <hho sn> hho |
  % m125
  \*2 { hho8 8 <hho sn> hho } |
  % m126
  hho8 8 <hho sn> hho hho8 8 <hho sn> <cr sn> |
  % m127-m129
  \*6 { hho8 8 <hho sn> hho } |
  % m130
  <cr sn> hho8 8 8 <cr sn> hho8 8 <cr sn> |
  % m131
  hho8 8 <hho sn> hho8 8. sn16 8 hho |
  % m132-m133
  \*4 { hho8 8 <hho sn> hho } |
  % m134
  hho8 8 <hho sn> hho8 8 8 8 <cr sn> |
  % m135-m137
  \*6 { hho8 8 <hho sn> hho } |
  % m138
  <cr sn>4 r8 8 r4 4 |
  % m139
  hho8 8 <hho sn>8. \pr sn16:32 8 tmh sn4 |
  \section

  %% Bridge
  \sectionLabel \markup \mybox { "Bridge" }
  % m140
  cr8 rd <rd sn>rd8 8 8 <rd sn> rd |
  % m141
  \*2 { rd8 8 <rd sn> rd } |
  % m142
  rd8 8 <rd sn> rd rd8 8 8 <cr sn> |
  % m143
  rd8 8 <rd sn> rd rd8 8 <rd sn> sn |
  % m144-m145
  \*4 { rd8 8 <rd sn> rd } |
  % m146
  <cr sn> rd8 8 8 <cr sn> rd8 8 <cr sn> |
  % m147-m149
  \*6 { rd8 8 <rd sn> rd } |
  % m150
  rd8 8 <rd sn> rd8 8 8 8 <cr sn> |
  % m151-m153
  \*6 { rd8 8 <rd sn> rd } |
  % m154
  <cr sn>4 r4 4 r8 8 |
  % m155
  r8 <sn fth>8 4 8 8 4 |
  \section

  %% Guitar Solo 3
  \sectionLabel \markup \mybox { "Guitar Solo 3" }
  % m156
  cr8 hh <hh sn> hh8 8 8 <hh sn> hh |
  % m157
  hh8 8 <hh sn> hh8 8 8 <hho sn>4 |
  % m158
  hh8 8 <hh sn> hh8 8 8 8 <cr sn> |
  % m159
  hh8 8 <hh sn> hh8 8 16 sn16 8 hh |
  % m160
  hh8 8 <hh sn> hh8 8 8 <hh sn> hh |
  % m161
  hh8 8 <hh sn> hh8 8 8 <hho sn>4 |
  % m162
  <cr sn>8 hh8 8 8 <cr sn>hh8 8 <cr sn> |
  % m163
  hh8 8 <hh sn> hh8 8 8 <hh sn> hh |
  % m164
  hh8 8 <hh sn> hh8 8 8 <hh sn> hh |
  % m165
  hh8 8 <hh sn> hh8 8 8 <hho sn>4 |
  % m166
  <cr sn>8 hh8 8 8 <cr sn>hh8 8 <cr sn> |
  % m167
  hh8 8 <hh sn> hh8 8 8 <hh sn> hh |
  % m168
  hh8 8 <hh sn> hh8 8 8 <hh sn> hh |
  % m169
  hh8 8 <hh sn> hh8 8 8 <hho sn>4 |
  % m170
  <cr sn>4 r4 4 cr8 8 |
  \section

  %% Bridge
  \sectionLabel \markup \mybox { "Bridge" }
  % m171
  r8 tmh16 16 16 8. th8 16 16 r tmh16 16 16 |
  % m172
  tmh16 8 tml16 \*4 tml16 \gr sn8 4 cr8 8 |
  % m173
  r8 tmh16 16 16 \*5 sn \*4 tmh sn16 16 |
  % m174
  sn16 16 tmh16 16 tml16 16 bd16 16 \gr fth8 4 cr8 8 |
  % m175
  r8 sn16 16 16-> 8.-> tmh8 8 tml8. sn16 |
  % m176
  sn16-> 16 16 16-> tmh16-> 16 16 16-> \gr tml8 4 cr8 8 |
  % m177
  r8 th8 16 8. tmh8 8 \*4 tmh16 |
  % m178
  \*4 tmh16 \*4 tml16 \*4 tl16 fth4 |
  \section

  %% Interlude
  \sectionLabel \markup \mybox { "Interlude" }
  % m179
  cr8 hh <hh sn> hho hh8 8 <hh sn> hh |
  % m180
  hh8 8 <hh sn> hho hh16 sn hh8 <hh sn> hh |
  % m181
  hh8 8 <hh sn> hho hh8 8 <hh sn> hh |
  % m182
  \*2 { hho8 8 <cr sn>8 8 } |
  \section

  %% Verse
  \sectionLabel \markup \mybox { "Verse" }
  % m183
  cr8 hh <hh sn> hho hh8 8 <hh sn> hh |
  % m184
  hh8 8 <hh sn> hho hh16 sn hh8 <hh sn> hh |
  % m185
  hh8 8 <hh sn> hho hh8 8 <hh sn> hh |
  % m186
  \*2 { hho8 8 <cr sn>8 8 } |
  % m187
  hh8 8 <hh sn> hho hh8 8 <hh sn> hh |
  % m188
  hh8 8 <hh sn> hho hh16 sn hh8 <hh sn> hh |
  % m189
  hh8 8 <hh sn> hho hh8 8 <hh sn> hh |
  % m190
  \*2 { hho8 8 <cr sn>8 8 } |
  % m191
  cr8 hh <hh sn> hho hh8 8 <hh sn> hh |
  % m192
  hh8 8 <hh sn> hho hh16 sn hh8 <hh sn> hh |
  % m193
  hh8 8 <hh sn> hho hh8 8 <hh sn> hh |
  % m194
  \*2 { hh8 8 <hho sn>8 8 } |
  % m195
  hh8 8 <hh sn> hho hh8 8 <hh sn> hh |
  % m196
  hh8 8 <hh sn> hho hh16 sn hh8 <hh sn> hh |
  % m197
  hh8 8 <hh sn> hho hh8 8 <hho sn> hho |
  % m198
  hho8 16 \pr sn:32 \*3 sn16 tmh tml16 16 fth16 16 <sn fth>8 fth16 16 |
  \section

  %% Pre-Chorus
  \sectionLabel \markup \mybox "Pre-Chorus"
  % m199
  ch4 <rd sn> rd <cr sn> |
  % m200
  cr <rd sn>8 sn rd4 <rd sn>16 \pr sn8. |
  % m201
  cr4 <rd sn> rd <cr sn> |
  % m202
  cr <rd sn>8 sn tml32 32 fth8. <cr sn>4 |
  % m203
  cr <rd sn> rd <cr sn> |
  % m204
  cr <rd sn>8 sn rd4 <rd sn>16 \pr sn8. |
  % m205
  cr4 <rd sn> rd <cr sn> |
  % m206
  cr8 \gr th8 8 r16 tmh16 16 sn16 16 tmh tml16 16 fth16 16 ftl8 |
  \section

  %% Chorus
  \sectionLabel \markup \mybox { "Chorus" }
  % m207
  cr8 rd <rd sn> rd8 8 8 <rd sn> rd |
  % m208
  cr8 rd16 16 <rd sn>8 rd16 16 cr8 rd <rd sn> rd16 16 |
  % m209
  cr8 rd <rd sn> rd8 8 8 <rd sn> rd |
  % m210
  rd8 8 \*2 { <rd sn> rd } <rd sn>8 sn16 16 |
  % m211
  cr8 rd <rd sn> rd8 8 8 <rd sn> rd16 16 |
  % m212
  cr8 rd <rd sn> rd cr rd <rd sn> rd16 16 |
  % m213
  cr8 rd <rd sn> rd8 8 8 <rd sn> rd |
  % m214
  rd8 8 \*2 { <rd sn> rd } <rd sn> sn16 16 |
  % m215
  cr8 rd <rd sn> rd8 8 8 <rd sn> rd16 16 |
  % m216
  cr8 rd <rd sn> rd16 16 cr8 rd <rd sn> rd16 16 |
  % m217
  cr8 rd <rd sn> rd8 8 8 <rd sn> rd |
  % m218
  rd8 8 \*2 { <rd sn> rd } <rd sn> sn16 16 |
  % m219
  cr8 rd <rd sn> rd8 8 8 <rd sn> rd |
  % m220
  \*2 { cr rd <rd sn> rd16 16 } |
  % m221
  cr8 rd <rd sn> rd8 8 sn8 16 8. |
  \section

  %% Outro
  \sectionLabel \markup \mybox { "Outro" }
  % m222
  \*2 { cr8 rd <rd sn> rd } |
  % m223
  cr8 tmh8 8. sn16 8 tmh8 16 sn8. |
  % m224
  ch4 r4 r2 |
  % m225
  cr4\rall 4 4 r4\stopRall |
  % m226
  \tempo 4=117
  cr4:32~ 4:32~ 4:32~ 4:32 |
  % m227-m229: free fill. \startMeasureCount counts this passage locally;
  % only every fourth bar would be printed, so this short fill shows no number.
  % m227
  cr4 \freeSlash \startMeasureCount rhythm4\fill 4 4 |
  % m228
  rhythm4 4 4 4 |
  % m229
  rhythm4 4\stopFill \stopSlash r8. sn16 4 \stopMeasureCount |
  % m230
  <cr bd>4 4 4 4 |
  % m231
  \time 2/4
  \gr sn8\rall \tuplet 3/2 { 8 bd8 8 }
  \gr sn8 \tuplet 3/2 { 8 bd4 } \stopRall |
  % m232
  \time 4/4
  \tempo 4=115
  <cr bd>4:32~ cr4:32~ 4:32~ 4:32 |
  % m233-m235: short fill; the count only reaches 2.
  \freeSlash \startMeasureCount rhythm4\fill 4 4 4 4 4 4 4 |
  % m235
  rhythm4 4\stopFill \stopSlash sn16 8. r4 \stopMeasureCount |
  % m236
  <cr bd>4:32~ cr4:32~ 4:32~ 4:32 |
  % m237
  \freeSlash \startMeasureCount
  rhythm4\fill 4 4 4 |
  % m238-m240: free solo; the local count prints (4) over m240.
  \*8 rhythm4 |
  % m240
  rhythm4 4 4 4\stopFill \stopSlash \stopMeasureCount |
  % m241
  bd8 8 \gr sn8 16 bd8. r4 <cr cr bd> |
  \fine
}
down = \drummode {
  % m1
  s1 |

  %% Intro
  % m2
  bd8. bd16 r8 bd r8. bd16 r16 bd8. |
  % m3
  bd8. bd16 r8 bd r8 bd16 bd r16 bd8. |
  % m4
  bd4 r8 bd r8. bd16 r16 bd8. |
  % m5
  bd8 bd16 bd r4 bd8 bd16 bd r4 |
  % m6
  bd8. bd16 r8 bd r8. bd16 r16 bd8. |
  % m7
  bd8. bd16 r8 bd r8. bd16 r16 bd8. |
  % m8
  bd4 r8 bd r8. bd16 r16 bd8. |
  % m9
  bd8 bd16 bd r4 bd8 bd16 bd r4 |
  % m10
  bd8. bd16 r8 bd r8. bd16 r16 bd8. |
  % m11
  bd8. bd16 r8 bd r8 bd16 bd r16 bd8. |
  % m12
  bd4 r8 bd r8. bd16 r16 bd8. |
  % m13
  bd8 bd16 bd r4 bd8 bd16 bd r4 |
  % m14
  bd8. bd16 r8 bd r8. bd16 r16 bd8. |
  % m15
  bd8. bd16 r8 bd r8. bd16 r16 bd8. |
  % m16
  bd4 r8 bd r8. bd16 r16 bd8. |
  % m17
  bd8 bd16 bd r4 bd8 bd16 bd r4 |
  % m18
  bd8. bd16 r8 bd r8. bd16 r16 bd8. |
  % m19
  bd8. bd16 r8 bd r bd r16 bd8. |
  % m20
  bd4 r8 bd r8. bd16 r16 bd8. |
  % m21
  bd4 hhp8 8 8 8 8 8 |

  %% Pre-Chorus
  % m22
  bd4 r r8 bd r4 |
  % m23
  bd8 16 16 r4 r8 bd16 16 r4 |
  % m24
  bd r r8 bd r4 |
  % m25
  bd8 bd16 16 r4 r8 bd16 16 r4 |
  % m26
  bd r r8 bd r4 |
  % m27
  bd8 16 16 r4 r8 bd16 16 r4 |
  % m28
  bd r r8 bd r4 |
  % m29
  bd4 hhp8 8 8 8 8 8 |

  %% Chorus
  % m30
  bd8 16 16 r4 bd8 16 16 r4 |
  % m31
  bd8 16 16 r4 bd8 16 16 r4 |
  % m32
  bd8 16 16 r bd8. 8 16 16 r bd8. |
  % m33
  bd8 16 16 r8 16 16 r8 16 16 r4 |
  % m34
  bd4 r r8 16 16 r4 |
  % m35
  \*2 { bd8 16 16 r4 } |
  % m36
  bd8 16 16 r bd8. 8 16 16 r4 |
  % m37
  bd8 16 16 r16 8 16 r16 8 16 r4 |
  % m38
  bd8 16 16 r4 bd8 16 16 r4 |
  % m39
  bd8 16 16 r4 bd8 16 16 r4 |
  % m40
  bd8 16 16 r bd8. 8 16 16 r4 |
  % m41
  bd8 16 16 r16 8 16 r16 8 16 r4 |
  % m42
  bd4 r bd8 16 16 r4 |
  % m43
  bd8 16 16 r4 bd8 16 16 r4 |
  % m44
  bd8 16 16 r bd8. 8 16 16 r4 |
  % m45
  bd4 hhp8 8 8 16 bd hhp8 8 |

  %% Interlude
  % m46
  bd8 16 16 r4 bd8 16 16 r16 bd8. |
  % m47
  bd8 16 16 r8 bd8 r8bd16 16 r16 bd8. |
  % m48
  bd8 16 16 r8 bd8 r8 bd16 16 r16 bd8. |
  % m49
  bd4 hhp8 8 8 8 8 bd |

  %% Verse
  % m50
  bd8 16 16 r8 bd8 r8 bd16 16 r16 bd8. |
  % m51
  bd8 16 16 r8 bd8 r8 bd16 16 r16 bd8. |
  % m52
  bd8 16 16 r8 bd8 r8 bd16 16 r16 bd8. |
  % m53
  \*2 { bd8 16 16 r4 } |
  % m54
  bd8 16 16 r8 bd8 r8 bd16 16 r16 bd8. |
  % m55
  bd8 16 16 r8 bd8 r8 bd16 16 r16 bd8. |
  % m56
  bd8 16 16 r8 bd8 r8 bd16 16 r16 bd8. |
  % m57
  \*2 { bd8 16 16 r4 } |
  % m58
  bd8 16 16 r8 bd8 r8 bd16 16 r16 bd8. |
  % m59
  bd8 16 16 r8 bd8 r8. bd16 r16 bd8. |
  % m60
  bd8 16 16 r8 bd8 r8 bd16 16 r16 bd8. |
  % m61
  \*2 { bd8 8 r4 } |
  % m62
  bd8 16 16 r8 bd8 r8 bd16 16 r16 bd8. |
  % m63
  bd8 16 16 r8 bd8 r8 bd16 16 r16 bd8. |
  % m64
  bd8 16 16 r8 bd8 r8 bd16 16 r16 bd8. |
  % m65
  bd8 8 r4 \*4 hhp8 |

  %% Pre-Chorus
  % m66
  bd4 r r8 bd r4
  % m67
  bd8 16 16 r4 r8 bd16 16 r4 |
  % m68
  bd4 r r8 bd r4 |
  % m69
  bd r bd8 8 r4 |
  % m70
  bd8 16 16 r4 r8 bd r4 |
  % m71
  bd4 r r8 bd r4 |
  % m72
  bd4 r r8 bd r4 |
  % m73
  bd4 hhp8 8 8 8 8 8 |

  %% Chorus
  % m74
  \*2 { bd8 16 16 r4 } |
  % m75
  \*2 { bd8 16 16 r4 } |
  % m76
  \*2 { bd8 16 16 r bd8. } |
  % m77
  bd8 16 16 r16 8 16 r16 8 16 r4 |
  % m78
  bd4 r r8 bd16 16 r4 |
  % m79
  bd4 r bd8 16 16 r4 |
  % m80
  \*2 { bd8 16 16 r4 } |
  % m81
  bd8 16 16 \*2 { r16 bd8 16 } r4 |
  % m82
  bd8 16 16 r4 r8 bd16 16 r4 |
  % m83
  \*2 { bd8 16 16 r4 } |
  % m84
  \*2 { bd8 16 16 r bd8. } |
  % m85
  bd8 16 16 \*2 { r16 bd8 16 } r4 |
  % m86
  \*2 { bd8 16 16 r4 } |
  % m87
  \*2 { bd8 16 16 r4 } |
  % m88
  bd8 16 16 r16 bd8. bd8 16 16 r4 |
  % m89
  bd4 hhp8 8 8 8 8 8 |

  %% Guitar Solo 1
  % m90-m107
  \*18 s1 |
  % m108
  bd4 r8 bd r4 r8 bd |
  % m109
  bd4 r8 bd r2 |
  % m110
  bd4 r8 bd r4 r8 bd |
  % m111
  r4 r8 bd bd4 bd8 8 |
  % m112
  bd4 r8 bd r4 r8 bd |
  % m113
  bd4 r8 bd r4 r8 bd |
  % m114
  r4 bd bd8 8 r4 |
  % m115
  bd4 8 8 r4 r8 bd |
  % m116-m118
  \*3 { bd4 r8 bd r4 r8 bd } |
  % m119
  s1 |
  % m120
  bd4 r8 bd r4 r8 bd |
  % m121
  bd4 r8 bd r2 |
  % m122-m123
  \*14 bd8 r4 |

  %% Guitar Solo 2
  % m124-m139
  \*64 bd4 |

  %% Guitar Solo 2
  % m140-m154
  \*60 bd4 |
  % m155
  r2 bd8 8 4 |

  %% Guitar Solo 3
  % m156-m169
  \*56 bd4 |
  % m170
  bd4 4 4 8 8 |

  %% Bridge
  % m171
  r4 r8 bd r4 bd |
  % m172
  r8 bd r4 r4 bd8 8 |
  % m173
  s1 |
  % m174
  r2 r4 bd8 8 |
  % m175
  s1 |
  % m176
  r2 r4 bd8 8 |
  % m177-m178
  s1 s1 |

  %% Interlude
  % m179
  bd8 16 16 r4 8 16 16 r16 8. |
  % m180
  bd8 16 16 r8 8 r8 16 16 r16 8. |
  % m181
  bd8 16 16 r8 8 r8 16 16 r16 8. |
  % m182
  \*2 { bd8 16 16 r4 } |

  %% Verse
  % m183
  bd8 16 16 r8 8 r8 16 16 r16 8. |
  % m184
  bd8 16 16 r8 8 r8 16 16 r16 8. |
  % m185
  bd8 16 16 r8 8 r8 16 16 r16 8. |
  % m186
  \*2 { bd8 16 16 r4 } |
  % m187
  bd8 16 16 r8 8 r8 16 16 r16 8. |
  % m188
  bd8 16 16 r8 8 r8 16 16 r16 8. |
  % m189
  bd8 16 16 r8 8 r8 16 16 r16 8. |
  % m190
  \*2 { bd8 16 16 r4 } |
  % m191
  bd8 16 16 r8 8 r8 16 16 r16 8. |
  % m192
  bd8 16 16 r8 8 r8 16 16 r16 8. |
  % m193
  bd8 16 16 r8 8 r8 16 16 r16 8. |
  % m194
  \*2 { bd8 16 16 r4 } |
  % m195
  bd8 16 16 r8 8 r8 16 16 r16 8. |
  % m196
  bd8 16 16 r8 8 r8 16 16 r16 8. |
  % m197
  bd8 16 16 r8 8 r8 16 16 r4 |
  % m198
  bd4 r4 r2 |

  %% Pre-Chorus
  % m199
  bd4 r4 r8 8 r4 |
  % m200
  bd8 16 16 r4 r8 16 16 r4 |
  % m201
  bd4 r4 r8 8 r4 |
  % m202
  bd8 16 16 r4 r8 8 r4 |
  % m203
  bd4 r4 r8 8 r4 |
  % m204
  bd8 16 16 r4 r8 16 16 r4 |
  % m205
  bd4 r4 r8 8 r4 |
  % m206
  bd4 r4 r2 |

  %% Chorus
  % m207
  \*2 { bd8 16 16 r4 } |
  % m208
  bd4 r4 8 16 16 r4 |
  % m209
  \*2 { bd8 16 16 r16 8. } |
  % m210
  bd8 16 16 \*2 { r16 bd8 16 } r4 |
  % m211
  bd8 16 16 r4 r8 16 16 r4 |
  % m212
  bd4 r8. 16 4 r4 |
  % m213
  \*2 { bd8 16 16 r16 8. } |
  % m214
  bd8 16 16 \*2 { r16 bd8 16 } r4 |
  % m215
  bd8 16 16 r4 r8 16 16 r4 |
  % m216
  bd4 r4 8 16 16 r4 |
  % m217
  \*2 { bd8 16 16 r16 8. }
  % m218
  bd8 16 16 \*2 { r16 bd8 16 } r4 |
  % m219
  bd8 16 16 r4 r8 16 16 r8 8 |
  % m220
  bd4 r4 8 16 16 r4 |
  % m221
  bd8 16 16 r4 4 r4 |

  %% Outro
  % m222
  bd4 r4 8 16 16 r4 |
  % m223
  bd8 hhp8 8 8 8 8 8 8 |
  % m224
  bd4 r4 r2 |
  % m225
  bd4 4 4 r4 |
  % m226
  bd4 r4 r2 |
  % m227
  bd4 s4 s2 |
  % m228-m230
  s1 s1 s1 |
  % m231
  s2 |
  % m232-m239
  \*8 s1 |
  % m240
  s4\rall s4 s4 s4\stopRall |
  % m241
  s1 |
}

\drumLegend

\score {
    \new DrumStaff \with {
        instrumentName = "Drums"
    } \drummode {
        <<
            { \new DrumVoice { \voiceOne \up } }
            { \new DrumVoice { \voiceTwo \down } }
        >>
    }
}
