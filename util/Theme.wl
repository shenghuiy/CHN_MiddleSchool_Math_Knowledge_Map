(* 全部颜色和字体的唯一来源，规范见 DESIGN.md。每个颜色是 {浅色 Tide Lamp, 深色 Ember Ribbon}，随笔记本的 LightDark 切换。
   theme["ink"]             一个颜色
   ApplyLessonStyle[nb]     让笔记本链接到 LessonStyle.nb；省略 nb 时用于当前笔记本
   UpdateLessonStyle[]      改过本文件后运行，重新生成 LessonStyle.nb；链接它的笔记本重新打开后生效 *)

styleFile = FileNameJoin[{DirectoryName[$InputFileName], "LessonStyle.nb"}];
themeFont = "LXGW WenKai";
themeHex = <|
   (* 笔记本背景不支持渐变，取 Tide Lamp 渐变的中间色 *)
   "canvas" -> {"#D3F0F2", "#0C0807"},
   "surface" -> {"#FBFBF0", "#1B1311"}, "outline" -> {"#7CC5D2", "#322B29"}, "label-back" -> {"#D3F0F2BF", "#0C0807BF"},
   "ink" -> {"#0A5B70", "#FFF3EA"}, "muted" -> {"#14748B", "#B39A8E"}, "faint" -> {"#7CC5D2", "#705F58"},
   "link" -> {"#14748B", "#FFF3EA"}, "edge" -> {"#4F8C9A", "#89766C"}, "edge-strong" -> {"#14748B", "#FFF3EA"},
   "node-edge" -> {"#14748B", "#0C0807"}, "prior" -> {"#FBFBF0", "#B39A8E"}, "on-deep" -> {"#FFFFFF", "#FFFFFF"}, "on-light" -> {"#06313B", "#0C0807"},
   (* 本课内容：浅色用黄油色，深色用表示“选中”的金色；深色的先修、后续取自丝带的品红和紫 *)
   "focus" -> {"#F4DC7A", "#FFC56B"}, "focus-edge" -> {"#E7C64A", "#FFC56B"},
   "before" -> {"#1E8FA8", "#E0348F"}, "after" -> {"#9AD3DC", "#7A3BFF"}|>;
(* 6 种色相，上册 6 章用深的，下册 6 章用浅的 *)
chapterHex = Transpose[{
    {"#2F6FB0", "#B0502A", "#2A7857", "#A8446E", "#6655AE", "#85650F", "#A3C6EE", "#F4B690", "#8FD3AE", "#F0B4C9", "#C3B9EE", "#DCC36C"},
    {"#0E74B8", "#CF4500", "#00806A", "#C8208C", "#7A3BFF", "#806A00", "#6FC0FF", "#FF7A1A", "#4ED8BA", "#FF8FD0", "#A98BFF", "#FFC56B"}}];

switched[hex_] := LightDarkSwitched @@ RGBColor /@ hex;
theme = switched /@ themeHex;
chapterColor = switched /@ chapterHex;

(* 笔记本主题：默认样式和代码着色用的 ThemeColor 都从这里取值 *)
notebookTheme[] := With[{pick = Function[k, RGBColor /@ <|
        "Foreground" -> themeHex["ink"][[k]], "Background" -> themeHex["canvas"][[k]],
        Splice[Thread[("Accent" <> ToString[#] & /@ Range[0, 9]) -> themeHex["edge-strong"][[k]]]],
        "Syntax1" -> chapterHex[[{5, 11}[[k]], k]], "Syntax2" -> chapterHex[[{1, 7}[[k]], k]], "Syntax3" -> themeHex["muted"][[k]],
        "Syntax4" -> chapterHex[[{3, 9}[[k]], k]], "Syntax5" -> chapterHex[[{1, 7}[[k]], k]], "Syntax8" -> themeHex["ink"][[k]]|>]},
   MapAt[Join[#, pick[1]] &, Key["LightModeColors"]] @ MapAt[Join[#, pick[2]] &, Key["DarkModeColors"]] @
     Append[AbsoluteCurrentValue[$FrontEnd, NotebookTheme], "Name" -> "Tide Lamp / Ember Ribbon"]];

(* 标题下的分隔线：深色是 Ember Ribbon 的三股丝带，浅色时透明 *)
ribbonHex = {"#7A3BFF", "#E0348F", "#FF4D5E", "#FF7A1A", "#FFC56B"};
ribbon = With[{color = Blend[RGBColor /@ ribbonHex, #] &, y = Function[{x, k}, 3.5 Sin[x/21 + 2.1 k]], half = Function[{x, k}, (1.1 + 0.7 Sin[x/34 + 1.7 k]) Min[1, (425 - x)/120]]},
   Graphics[Table[{LightDarkSwitched[RGBColor[0, 0, 0, 0], color[x/420]],
       (* 每段多画一点，盖住接缝 *)
       Polygon[Join[{#, y[#, k] - half[#, k]} & /@ {x, x + 5}, {#, y[#, k] + half[#, k]} & /@ {x + 5, x}]]},
      {k, 3}, {x, 0, 416, 4}], ImageSize -> {420, 12}, PlotRange -> {{0, 420}, {-6, 6}}, AspectRatio -> Full]];
(* 标签默认居中，用占满整行的单元格才能和标题左对齐 *)
underline := CellFrameLabels -> {{None, None}, {Cell[BoxData[PaneBox[ToBoxes[ribbon], ImageSize -> Full, Alignment -> Left]], "Text", CellMargins -> 0], None}};

lessonStyles[] := Notebook[{
    Cell[StyleData[StyleDefinitions -> "Default.nb"]],
    Cell[StyleData["Notebook"], NotebookTheme -> notebookTheme[], Background -> theme["canvas"]],
    style["Title", 40, "ink", Bold, CellMargins -> {{28, 28}, {0, 30}}, underline],
    style["Subtitle", 20, "muted", Plain, CellMargins -> {{28, 28}, {16, 4}}],
    style["Section", 28, "ink", Bold, CellMargins -> {{28, 28}, {2, 30}}, CellFrame -> None, underline],
    style["Subsection", 21, "ink", Bold, CellMargins -> {{28, 28}, {6, 20}}],
    style["Subsubsection", 17, "ink", Bold, CellMargins -> {{28, 28}, {4, 14}}],
    style["Text", 17, "ink", Plain, LineSpacing -> {1.1, 2}, CellMargins -> {{28, 28}, {8, 8}}],
    style["Item", 17, "ink", Plain, LineSpacing -> {1.1, 2}],
    style["ItemNumbered", 17, "ink", Plain, LineSpacing -> {1.1, 2}],
    Splice[Cell[StyleData[#], CellFrame -> 1.2, CellFrameColor -> theme["outline"], CellFrameRoundingRadius -> 14, CellFrameMargins -> {{16, 16}, {10, 10}},
        Background -> theme["surface"], CellMargins -> {{66, 28}, {6, 10}}] & /@ {"Input", "Code"}],
    (* 输出的字体由 CodeFont 决定，直接设 FontFamily 无效 *)
    Cell[StyleData["Output"], StyleHints -> <|"CodeFont" -> themeFont|>, CellMargins -> {{66, 28}, {10, 6}}]},
   StyleDefinitions -> "StylesheetFormatting.nb"];
style[name_, size_, color_, weight_, opts___] := Cell[StyleData[name],
   FontFamily -> themeFont, FontSize -> size, FontWeight -> weight, FontColor -> theme[color], opts];

ApplyLessonStyle[nb_ : Automatic] := SetOptions[Replace[nb, Automatic :> EvaluationNotebook[]], StyleDefinitions -> styleFile];
UpdateLessonStyle[] := Export[styleFile, lessonStyles[], "NB"];
