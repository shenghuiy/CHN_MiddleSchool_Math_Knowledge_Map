(* 课件：多边形的内角和（八下 21.1，教材第 50–51 页）。先加载 MathGraph.wl，颜色和字体取自 Theme.wl。
   SplitPolygonLesson[]   第 1 步：拖动边数，从顶点 A1 画对角线，把多边形分成三角形 *)

(* 顶点都在同一个椭圆上，所以一定是凸多边形；间隔不均匀，避免让人以为只对正多边形成立 *)
polygonVertices[n_] := Table[With[{t = 90 Degree + 360 Degree/n (i - 1 + 0.25 Sin[2.4 (i - 1)])}, {1.15 Cos[t], Sin[t]}], {i, n}];

(* 三角形三个内角的扇形 *)
angleMarks[triangle_] := With[{radius = Min[0.17, 0.3 Min[EuclideanDistance @@@ Subsets[triangle, {2}]]]},
   Table[With[{p = triangle[[i]], directions = ArcTan @@@ (Delete[triangle, i] - Threaded[triangle[[i]]])},
     Disk[p, radius, Sort[directions] /.
       {a_, b_} /; b - a > Pi :> {b, a + 2 Pi}]], {i, 3}]];

(* 画最后一条对角线时，剩下的部分也成为三角形 *)
triangleCount[n_, k_] := If[k == n - 3, n - 2, k];

splitPolygon[n_, k_] := With[{p = N[polygonVertices[n]]},
   Graphics[{
     {theme["surface"], Polygon[p]},
     Table[With[{triangle = p[[{1, i + 1, i + 2}]], color = theme[If[OddQ[i], "part-a", "part-b"]]},
       {{Opacity[0.3], color, Polygon[triangle]}, {color, angleMarks[triangle]},
        Text[Style[i, font[16, ink], Bold], Mean[triangle]]}], {i, triangleCount[n, k]}],
     {theme["active"], AbsoluteThickness[2], AbsoluteDashing[{6, 5}], Line[{p[[1]], #}] & /@ p[[3 ;; k + 2]]},
     {EdgeForm[{theme["edge-strong"], AbsoluteThickness[3]}], FaceForm[], Polygon[p]},
     {theme["edge-strong"], AbsolutePointSize[7], Point[p]},
     MapIndexed[Text[Style[Subscript["A", #2[[1]]], font[17, ink]], 1.13 #1] &, p]},
    PlotRange -> {{-1.4, 1.4}, {-1.25, 1.25}}, ImageSize -> 470]];

(* 3 边形到 n 边形的记录；当前一行画完对角线才显示结果 *)
splitTable[n_, k_] := Grid[
   Prepend[
    Table[If[m < n || k == n - 3, {m, m - 3, m - 2, Row[{m - 2, " × 180° = ", 180 (m - 2), "°"}]}, {m, "？", "？", "？"}], {m, 3, n}],
    Style[#, Bold] & /@ {"边数", "对角线", "三角形", "内角和"}],
   BaseStyle -> {font[16, ink]}, Alignment -> {Center, Center}, Spacings -> {1.6, 0.7},
   Dividers -> {{}, {2 -> theme["edge-strong"]}}, Background -> {None, None, {{n - 1, n - 1}, {1, 4}} -> theme["selected"]},
   Frame -> {None, None, {{n - 1, n - 1}, {1, 4}} -> theme["selected-edge"]}];

highlight[parts__] := Style[Row[{parts}], theme["highlight"]];
splitStatus[n_, k_] := Style[
   If[k == n - 3,
    Row[{n, " 边形：画了 ", k, " 条对角线，分成 ", highlight[n - 2, " 个三角形"]}],
    Row[{n, " 边形：已画 ", k, " 条对角线，", highlight["还能再画 ", n - 3 - k, " 条"]}]], font[18, ink], Bold];

SplitPolygonLesson[] := Manipulate[
   Grid[{{splitStatus[n, k], SpanFromLeft}, {splitPolygon[n, k], Pane[splitTable[n, k], {360, 400}, Alignment -> {Left, Center}]}}, Alignment -> Left],
   (* 对角线已画完时，改变边数后仍保持画完 *)
   {{n, 6, "边数 n"}, 3, 10, 1, TrackingFunction -> ((k = If[k == n - 3, # - 3, Min[k, # - 3]]; n = #) &), ControlType -> Slider},
   {{k, 0, "对角线条数"}, 0, Dynamic[Max[1, n - 3]], 1, Enabled -> Dynamic[n > 3], ControlType -> Slider},
   ControlPlacement -> Top, LabelStyle -> {font[16, ink]}, Paneled -> False, FrameMargins -> 0, AppearanceElements -> None, SaveDefinitions -> True];
