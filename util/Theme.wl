(* 全部颜色和字体的唯一来源，规范见 DESIGN.md。每个颜色是 {浅色 Tide Lamp, 深色 Spearmint Arc}，随笔记本的 LightDark 切换。
   theme["ink"]             一个颜色
   ApplyLessonStyle[nb]     让笔记本链接到 LessonStyle.nb；省略 nb 时用于当前笔记本
   UpdateLessonStyle[]      改过本文件后运行，重新生成 LessonStyle.nb；链接它的笔记本重新打开后生效 *)

styleFile = FileNameJoin[{DirectoryName[$InputFileName], "LessonStyle.nb"}];
themeFont = "LXGW WenKai";
themeHex = <|
   (* 笔记本背景不支持渐变，取 Tide Lamp 渐变的中间色 *)
   "canvas" -> {"#D3F0F2", "#0E1110"},
   "surface" -> {"#FBFBF0", "#191D1C"}, "outline" -> {"#7CC5D2", "#2C3230"}, "label-back" -> {"#D3F0F2BF", "#0E1110BF"},
   (* 深色的单元格不描边；弹出的卡片同时只有一张，用半透明薄荷绿描边 *)
   "cell-edge" -> {"#7CC5D2", "#191D1C"}, "card-edge" -> {"#7CC5D2", "#5FD49B8C"},
   "ink" -> {"#0A5B70", "#FFFFFF"}, "muted" -> {"#14748B", "#98A19D"}, "faint" -> {"#7CC5D2", "#5E6663"},
   (* highlight 是标题里唯一变色的词，浅色时和正文同色；active 是链接和正在看的连线 *)
   "highlight" -> {"#0A5B70", "#5FD49B"}, "active" -> {"#14748B", "#5FD49B"},
   "edge" -> {"#4F8C9A", "#98A19D"}, "edge-strong" -> {"#14748B", "#C9CCC6"}, "node-edge" -> {"#14748B", "#0E1110"},
   "on-deep" -> {"#FFFFFF", "#FFFFFF"}, "on-light" -> {"#06313B", "#0B1F15"},
   "selected" -> {"#FBFBF0", "#000000"}, "selected-edge" -> {"#FBFBF0", "#5FD49B"},
   (* 深色的三种角色只靠明暗和空心、实心就能区分：本课实心薄荷绿，先修空心薄荷环，后续实心灰 *)
   "focus" -> {"#F4DC7A", "#5FD49B"}, "focus-edge" -> {"#E7C64A", "#5FD49B"},
   "before" -> {"#1E8FA8", "#15291F"}, "before-edge" -> {"#14748B", "#5FD49B"}, "after" -> {"#9AD3DC", "#5E6663"},
   "prior" -> {"#FBFBF0", "#191D1C"}, "prior-edge" -> {"#14748B", "#98A19D"},
   (* 课件里相邻两块的颜色 *)
   "part-a" -> {"#1E8FA8", "#5FD49B"}, "part-b" -> {"#9AD3DC", "#98A19D"}|>;
(* 前 6 个是上册，后 6 个是下册。浅色为 6 种色相；深色上册为灰阶、下册为绿阶，按章由暗到亮，
   相邻两级在红、绿、蓝色弱和全灰度下 OKLab 色差都不小于 8 *)
chapterHex = Transpose[{
    {"#2F6FB0", "#B0502A", "#2A7857", "#A8446E", "#6655AE", "#85650F", "#A3C6EE", "#F4B690", "#8FD3AE", "#F0B4C9", "#C3B9EE", "#DCC36C"},
    {"#5E6663", "#7B8380", "#98A19D", "#BBC0BA", "#DDDFDB", "#FFFFFF", "#246B4A", "#308B62", "#3FAD7B", "#5ACE96", "#A1E6C1", "#E4FBF0"}}];
(* 数与代数、图形与几何、统计与概率、综合与实践 *)
domainHex = Transpose[{{"#2F6FB0", "#B0502A", "#2A7857", "#85650F"}, {"#5FD49B", "#FFFFFF", "#98A19D", "#5E6663"}}];

switched[hex_] := LightDarkSwitched @@ RGBColor /@ hex;
theme = switched /@ themeHex;
chapterColor = switched /@ chapterHex;
domainColor = switched /@ domainHex;
(* 写在各章颜色上的数字：底色暗用白字，底色亮用深字 *)
chapterInk = switched@MapIndexed[themeHex[If[First[ColorConvert[RGBColor[#1], "LAB"]] < 0.53, "on-deep", "on-light"]][[#2[[1]]]] &, #] & /@ chapterHex;

(* 笔记本主题：默认样式和代码着色用的 ThemeColor 都从这里取值 *)
notebookTheme[] := With[{pick = Function[k, RGBColor /@ <|
        "Foreground" -> themeHex["ink"][[k]], "Background" -> themeHex["canvas"][[k]],
        Splice[Thread[("Accent" <> ToString[#] & /@ Range[0, 9]) -> themeHex["active"][[k]]]],
        "Syntax1" -> {"#6655AE", "#5FD49B"}[[k]], "Syntax2" -> {"#2F6FB0", "#C9CCC6"}[[k]], "Syntax3" -> themeHex["muted"][[k]],
        "Syntax4" -> {"#2A7857", "#A1E6C1"}[[k]], "Syntax5" -> {"#2F6FB0", "#C9CCC6"}[[k]], "Syntax8" -> themeHex["ink"][[k]]|>]},
   MapAt[Join[#, pick[1]] &, Key["LightModeColors"]] @ MapAt[Join[#, pick[2]] &, Key["DarkModeColors"]] @
     Append[AbsoluteCurrentValue[$FrontEnd, NotebookTheme], "Name" -> "Tide Lamp / Spearmint Arc"]];

(* 标题下的分隔线：深色是拉直的 Spearmint Arc 刻度弧，九段，中间一段亮；浅色时透明 *)
gauge = Graphics[
   MapIndexed[{LightDarkSwitched[RGBColor[0, 0, 0, 0], RGBColor[If[#2 == {5}, "#5FD49B", "#363C3A"]]], Rectangle[{#1[[1]] + 0.15, 0}, {#1[[2]] - 0.15, 1}]} &,
    Partition[{-20, -16, -12, -7, -3, 3, 7, 12, 16, 20}, 2, 1]], ImageSize -> {420, 5}, PlotRange -> {{-20, 20}, {0, 1}}, AspectRatio -> Full];
(* 标签默认居中，用占满整行的单元格才能和标题左对齐 *)
underline := CellFrameLabels -> {{None, None}, {Cell[BoxData[PaneBox[ToBoxes[gauge], ImageSize -> Full, Alignment -> Left]], "Text", CellMargins -> 0], None}};

lessonStyles[] := Notebook[{
    Cell[StyleData[StyleDefinitions -> "Default.nb"]],
    Cell[StyleData["Notebook"], NotebookTheme -> notebookTheme[], Background -> theme["canvas"]],
    style["Title", 40, "ink", Bold, CellMargins -> {{28, 28}, {0, 30}}, underline],
    style["Subtitle", 20, "muted", Plain, CellMargins -> {{28, 28}, {16, 4}}],
    style["Section", 28, "ink", Bold, CellMargins -> {{28, 28}, {2, 30}}, CellFrame -> None, underline],
    style["Subsection", 21, "ink", Bold, CellMargins -> {{28, 28}, {6, 20}}],
    style["Subsubsection", 17, "ink", Bold, CellMargins -> {{28, 28}, {4, 14}}],
    (* 每个标题只把一个词设成这个样式 *)
    Cell[StyleData["Highlight"], FontColor -> theme["highlight"]],
    style["Text", 17, "ink", Plain, LineSpacing -> {1.1, 2}, CellMargins -> {{28, 28}, {8, 8}}],
    style["Item", 17, "ink", Plain, LineSpacing -> {1.1, 2}],
    style["ItemNumbered", 17, "ink", Plain, LineSpacing -> {1.1, 2}],
    Splice[Cell[StyleData[#], CellFrame -> 1.2, CellFrameColor -> theme["cell-edge"], CellFrameRoundingRadius -> 14, CellFrameMargins -> {{16, 16}, {10, 10}},
        Background -> theme["surface"], CellMargins -> {{66, 28}, {6, 10}}] & /@ {"Input", "Code"}],
    (* 输出的字体由 CodeFont 决定，直接设 FontFamily 无效 *)
    Cell[StyleData["Output"], StyleHints -> <|"CodeFont" -> themeFont|>, CellMargins -> {{66, 28}, {10, 6}}]},
   StyleDefinitions -> "StylesheetFormatting.nb"];
style[name_, size_, color_, weight_, opts___] := Cell[StyleData[name],
   FontFamily -> themeFont, FontSize -> size, FontWeight -> weight, FontColor -> theme[color], opts];

ApplyLessonStyle[nb_ : Automatic] := SetOptions[Replace[nb, Automatic :> EvaluationNotebook[]], StyleDefinitions -> styleFile];
UpdateLessonStyle[] := Export[styleFile, lessonStyles[], "NB"];
