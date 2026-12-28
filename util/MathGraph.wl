(* 八年级数学知识图谱。颜色和字体在 Theme.wl 中定义，数据和教材在 ../grade8_math。加载：Get["...\\MathGraph.wl", CharacterEncoding -> "UTF-8"]
   KnowledgeGraph[]            全书紧凑图：节点不写名称，颜色和数字表示所属的章
   KnowledgeGraph["勾股定理"]   在图中高亮，只写相关知识点的名称；参数可为知识点名、id、例题号（如 "20.1-例2"）或它们的列表
   KnowledgeGraph["Compact" -> False]、KnowledgeGraph["勾股定理", "Compact" -> False]
                               宽图：每章一列，写出全部名称
   FocusGraph["20.1-例2"]      只画相关节点：向前两层先修、向后一层后续
   FocusGraph["21.3-例4", "Orientation" -> Left]   从左往右排；默认 Top，从上往下排
   RandomLesson[]              随机抽一个知识点和它的一道例题
   TextbookPage["20.1-例2"]    教材原页；也可用 TextbookPage["下", 33]（PDF 页码）
   FindResources["pythagorean theorem"]  查资源库和 Demonstrations，结果缓存到 grade8_math/data/resource_cache.json *)

(* 重新加载时先清掉旧定义：参数写法改过的函数，旧定义会留在内核里并优先于新定义 *)
ClearAll[KnowledgeGraph, FocusGraph, RandomLesson, TextbookPage, FindResources, resolve, label, card, exampleLink, hoverCard, hoverVertex,
  openCard, edgeStyle, compactGraph, frameworkGraph];

$mathRoot = FileNameJoin[{ParentDirectory[DirectoryName[$InputFileName]], "grade8_math"}];
Get[FileNameJoin[{DirectoryName[$InputFileName], "Theme.wl"}], CharacterEncoding -> "UTF-8"];
dataFile[name_] := FileNameJoin[{$mathRoot, "data", name}];

knowledge = Import[dataFile["knowledge.json"], "RawJSON"];
topics = Association[#id -> # & /@ knowledge["nodes"]];
idByName = Association[#name -> #id & /@ SortBy[knowledge["nodes"], #grade &]];
examples = Association[
   #1 -> <|"id" -> #1, "page" -> #2, "topics" -> StringSplit[#3], "title" -> #4|> & @@@
    Rest@Import[dataFile["examples.tsv"], "TSV", CharacterEncoding -> "UTF-8"]];
topicExamples = GroupBy[Catenate[Thread[#topics -> #id] & /@ Values[examples]], First -> Last];
edges = DirectedEdge[#from, #to] & /@ knowledge["edges"];
base = Graph[Keys[topics], edges];

(* 布局：每章一列；七年级及以前的先修点放在首次用到它的那一章下方 *)
chapterOf[id_] := StringSplit[topics[id, "chapter"]][[2 ;; 3]];
sectionOf[id_] := First[StringCases[topics[id, "chapter"], RegularExpression["\\d\\d\\.\\d"]], "99"];
grade8 = Select[Keys[topics], topics[#, "grade"] == 8 &];
prior = Complement[Keys[topics], grade8];
chapters = DeleteDuplicates[chapterOf /@ grade8];
column = AssociationThread[grade8 -> (FirstPosition[chapters, chapterOf[#]][[1]] & /@ grade8)];
priorColumn = AssociationMap[Min@Lookup[column, VertexOutComponent[base, #, {1}], Nothing] &, prior];
columnWidth = 4.8;
stack[cols_, top_] := Association@KeyValueMap[
    Function[{x, ids}, MapIndexed[#1 -> {columnWidth x, top - #2[[1]]} &, SortBy[ids, sectionOf]]], GroupBy[Keys[cols], cols]];
rows = Max[Counts[Values[column]]];
coords = Join[stack[column, 0], stack[priorColumn, -rows - 1]];

domainColor = AssociationThread[{"数与代数", "图形与几何", "统计与概率", "综合与实践"} -> chapterColor[[{1, 2, 3, 6}]]];
roleColor = <|"本课内容" -> theme["focus"], "先修知识" -> theme["before"], "后续知识" -> theme["after"]|>;
ink = theme["ink"];
nodeEdge = EdgeForm[{AbsoluteThickness[1], theme["node-edge"]}];
font[size_, color_] := Sequence[FontFamily -> themeFont, FontSize -> size, FontColor -> color];

textbookPDF[volume_] := First[FileNames["*八年级" <> volume <> "册*.pdf", $mathRoot], None];
volumeOf[exampleID_] := If[ToExpression[StringTake[exampleID, 2]] <= 18, "上", "下"];
(* 点击后新开笔记本：教材原页，下面是这道例题的 FocusGraph *)
exampleLink[id_] := With[{title = "例题 " <> id <> "  " <> examples[id, "title"]},
   Button[MouseAppearance[Style[title, font[13, theme["link"]], Underlined], "LinkHand"],
    CreateDocument[{ExpressionCell[TextbookPage[id], "Output"], ExpressionCell[Defer[FocusGraph[id]], "Input"], ExpressionCell[FocusGraph[id], "Output"]},
     WindowTitle -> title, StyleDefinitions -> styleFile],
    Appearance -> None, Method -> "Queued"]];

card[id_] := With[{t = topics[id]},
   Framed[Style[Column[{Style[t["name"], Bold, 15], Style[t["chapter"], theme["muted"]], t["description"],
       "掌握：" <> StringRiffle[t["mastery_criteria"], "；"],
       Splice[exampleLink /@ Lookup[topicExamples, id, {}]]},
      ItemSize -> 34], font[13, ink]],
    Background -> theme["surface"], FrameStyle -> Directive[theme["outline"], AbsoluteThickness[1.2]], RoundingRadius -> 14, FrameMargins -> 14]];

(* 悬停 0.4 秒弹出卡片；鼠标可移入卡片点链接，离开节点和卡片后关闭。
   Tooltip 随鼠标离开而消失，里面的链接点不到；AttachCell 挂在图形内部会被裁掉，所以挂到窗口上。
   打开和关闭共用一个计时器，后来的事件取消先前的 *)
SetAttributes[after, HoldRest];
after[seconds_, action_] := (Quiet[TaskRemove[hoverTask]]; hoverTask = SessionSubmit[ScheduledTask[action, {seconds}]]);
(* 按坐标判断鼠标是否在卡片上：卡片弹出时可能正好盖住鼠标，这时不会有 MouseEntered *)
cardRange = {{0, 0}, {0, 0}};
overCard[] := With[{p = MousePosition["WindowAbsolute"]}, ListQ[p] && And @@ MapThread[Between, {p, cardRange}]];
closeSoon[] := after[0.3, If[overCard[], closeSoon[], Quiet[NotebookDelete[hoverCell]]]];
(* 坐标到弹出时才取，因为刚进入节点时 MousePosition 可能是 None *)
hoverCard[face_, id_] := EventHandler[face, {
    "MouseEntered" :> With[{nb = EvaluationNotebook[]},
      after[0.4, openCard[id, nb, MousePosition["WindowAbsolute"], MousePosition["WindowScaled"]]]],
    "MouseExited" :> closeSoon[]}];
(* 卡片左上角对准鼠标；靠近右边或底边时往回挪，留在窗口内。x/sx、y/sy 是窗口宽、高 *)
openCard[id_, nb_, {x_, y_}, {sx_, sy_}] := Module[{content = card[id], width, height, left, top},
  {width, height} = Rasterize[content, "RasterSize", ImageResolution -> 72] + 20;
  {left, top} = {Max[0, Min[x, x/sx - width]], Max[0, Min[y, y/sy - height]]};
  Quiet[NotebookDelete[hoverCell]];
  cardRange = {{left, left + width}, {top, top + height}};
  hoverCell = AttachCell[nb, content, {Left, Top}, Offset[{left, -top}, 0], {Left, Top}]];
(* 半透明底色让名称不被连线划过 *)
label[id_, size_, color_, position_, format_ : Identity] := Placed[hoverCard[Style[format[topics[id, "name"]], font[size, color], Background -> theme["label-back"]], id], position];
hoverVertex[center_, id_, size_] := hoverCard[Disk[center, size], id];

resolve::unknown = "找不到知识点或例题：`1`";
resolve[list_List] := Union @@ (resolve /@ list);
resolve[x_String] := Which[
   KeyExistsQ[examples, x], examples[x, "topics"],
   KeyExistsQ[topics, x], {x},
   KeyExistsQ[idByName, x], {idByName[x]},
   True, Message[resolve::unknown, x]; Abort[]];

(* 每个相关节点 -> 角色；本课内容优先，其次先修 *)
roles[core_, back_] := Join[
   AssociationThread[Complement[VertexOutComponent[base, core, 1], core] -> "后续知识"],
   AssociationThread[Complement[VertexInComponent[base, core, back], core] -> "先修知识"],
   AssociationThread[core -> "本课内容"]];

legend[colors_] := PointLegend[Values[colors], Style[#, font[13, ink]] & /@ Keys[colors], LegendMarkerSize -> 14, LegendLayout -> "Row"];

Options[KnowledgeGraph] = {"Compact" -> True};
KnowledgeGraph[OptionsPattern[]] := If[OptionValue["Compact"],
   compactGraph[Keys[topics], {}],
   frameworkGraph[AssociationMap[domainColor[topics[#, "domain"]] &, Keys[topics]], {}, domainColor]];
KnowledgeGraph[x : _String | {__String}, OptionsPattern[]] := With[{core = resolve[x]},
   With[{role = roles[core, 1]},
    If[OptionValue["Compact"], compactGraph[Keys[role], core], frameworkGraph[roleColor /@ role, core, roleColor]]]];

(* Graph 的边默认半透明，所以要写明 Opacity；高亮时无关的边退后 *)
edgeStyle[core_] := # -> If[core =!= {} && IntersectingQ[List @@ #, core],
      Directive[theme["edge-strong"], AbsoluteThickness[3], Opacity[1]],
      Directive[theme["edge"], AbsoluteThickness[1.5], Opacity[If[core === {}, 1, 0.4]]]] & /@ edges;

frameworkGraph[color_, core_, colors_] := Legended[
   Graph[Keys[topics], edges,
    VertexCoordinates -> Normal[coords],
    VertexStyle -> (# -> Directive[nodeEdge, Lookup[color, #, theme["outline"]]] & /@ Keys[topics]),
    VertexSize -> (# -> Which[MemberQ[core, #], 0.45, KeyExistsQ[color, #], 0.28, True, 0.18] & /@ Keys[topics]),
    VertexShapeFunction -> hoverVertex,
    VertexLabels -> (# -> label[#, If[MemberQ[core, #], 14, 10], If[KeyExistsQ[color, #], ink, theme["faint"]], After] & /@ Keys[topics]),
    EdgeStyle -> edgeStyle[core],
    EdgeShapeFunction -> GraphElementData["CurvedArc", "Curvature" -> 0.3],
    Epilog -> {
      MapIndexed[Text[Style[StringRiffle[#1, "\n"], font[13, ink], Bold], {columnWidth #2[[1]], 0}, {-1, -1}] &, chapters],
      Text[Style["七年级及以前的先修知识", font[13, theme["muted"]], Bold], {columnWidth, -rows - 1.2}, {-1, 0}]},
    PlotRangeClipping -> False, ImagePadding -> {{20, 160}, {20, 70}}, ImageSize -> 2400],
   Placed[legend[colors], Above]];

(* 紧凑图：力导向布局，位置不再表示章，改用颜色。12 种色相难以分辨，所以上下册共用 6 种色相，
   上册深、下册浅，并在节点里写章号 *)
chapterNumber[k_] := Style[k + 12, FontFamily -> "Arial", FontSize -> 9, Bold, FontColor -> theme[If[k <= 6, "on-deep", "on-light"]]];
compactCoords = Thread[Keys[topics] -> GraphEmbedding[Graph[Keys[topics], UndirectedEdge @@@ edges], "GravityEmbedding"]];
compactLegend = Style[Column[{
     Grid[Partition[MapIndexed[Row[{Graphics[{nodeEdge, chapterColor[[#2[[1]]]], Disk[], Text[chapterNumber[#2[[1]]]]}, ImageSize -> 16, BaselinePosition -> Scaled[0.25]],
           " ", #1[[2]]}] &, chapters], 6], Alignment -> Left, Spacings -> {1.5, 0.5}, ItemSize -> Full],
     Row[{Graphics[{nodeEdge, theme["prior"], Disk[]}, ImageSize -> 12, BaselinePosition -> Scaled[0.2]], " 七年级及以前的先修知识"}]}], font[12, ink]];

compactGraph[shown_, core_] := With[{shownQ = AssociationThread[shown -> True]},
   Legended[
    Graph[Keys[topics], edges,
     VertexCoordinates -> compactCoords,
     VertexStyle -> (# -> Directive[Which[MemberQ[core, #], EdgeForm[{AbsoluteThickness[3], theme["focus-edge"]}], KeyExistsQ[shownQ, #], nodeEdge, True, EdgeForm[theme["outline"]]],
           If[KeyExistsQ[column, #], chapterColor[[column[#]]], theme["prior"]],
           Opacity[If[KeyExistsQ[shownQ, #], 1, 0.25]]] & /@ Keys[topics]),
     VertexSize -> (# -> {"Scaled", Which[MemberQ[core, #], 0.034, KeyExistsQ[column, #], 0.024, True, 0.016]} & /@ Keys[topics]),
     VertexShapeFunction -> (hoverCard[{Disk[#1, #3], If[KeyExistsQ[shownQ, #2] && KeyExistsQ[column, #2], Text[chapterNumber[column[#2]], #1], Nothing]}, #2] &),
     VertexLabels -> If[core === {}, None, # -> label[#, If[MemberQ[core, #], 15, 12], ink, After] & /@ shown],
     EdgeStyle -> edgeStyle[core], EdgeShapeFunction -> GraphElementData["Arrow", "ArrowSize" -> 0.013],
     ImageSize -> 760, ImagePadding -> {{10, If[core === {}, 10, 120]}, {10, 10}}],
    Placed[compactLegend, Above]]];

(* 长名称折成每行不超过 max 个字、长短相近的几行 *)
wrap[max_][name_] := With[{n = StringLength[name]}, StringRiffle[StringPartition[name, UpTo[Ceiling[n/Ceiling[n/max]]]], "\n"]];

(* 连线会穿过别的节点时，弯一下绕开，免得看成和那个节点相连 *)
detour[{a_, b_}, points_] := With[{others = Select[points, Min[EuclideanDistance[#, a], EuclideanDistance[#, b]] > 1 &]},
   If[others =!= {} && Min[RegionDistance[Line[{a, b}], others]] < 14, BezierCurve[{a, (a + b)/2 + 60 Normalize[Cross[b - a]], b}], {a, b}]];

Options[FocusGraph] = {"Orientation" -> Top};
FocusGraph::orientation = "Orientation 只能是 Left 或 Top，不能是 `1`";
(* 坐标的单位是磅：先把分层布局换算成格子，再乘以格距，所以图的大小由节点数决定 *)
FocusGraph[x_, OptionsPattern[]] := Module[{role = roles[resolve[x], 2], g, p, place, line, size},
   g = Subgraph[base, Keys[role]];
   {place, line} = Switch[OptionValue["Orientation"],
     Left, {{-130 #2, 64 #1} &, 8},
     Top, {{84 #1, 100 #2} &, 5},
     _, Message[FocusGraph::orientation, OptionValue["Orientation"]]; Abort[]];
   p = Round[GraphEmbedding[g, {"LayeredDigraphEmbedding", "Orientation" -> Top}], 0.001];
   p = place @@@ Transpose[{p[[All, 1]]/Min[Differences[Sort[#]] & /@ GatherBy[p, Last][[All, All, 1]]], p[[All, 2]]/Min[Differences[Union[p[[All, 2]]]]]}];
   size = MinMax[#, 12] & /@ Transpose[p];
   Legended[
    Graph[VertexList[g], EdgeList[g],
     VertexCoordinates -> p,
     VertexStyle -> (# -> Directive[nodeEdge, roleColor[role[#]]] & /@ Keys[role]),
     VertexShapeFunction -> (hoverVertex[#1, #2, 9] &),
     VertexLabels -> (# -> label[#, 14, ink, Below, Style[wrap[line][#], Background -> theme["canvas"]] &] & /@ Keys[role]),
     EdgeStyle -> Directive[theme["edge-strong"], AbsoluteThickness[2], Opacity[1], Arrowheads[{{Medium, 1}}]],
     EdgeShapeFunction -> (Arrow[detour[#1[[{1, -1}]], p], 10] &),
     PlotRange -> size, ImagePadding -> {{50, 50}, {55, 5}}, ImageSize -> Subtract @@@ Reverse /@ size + {100, 60}],
    Placed[legend[roleColor], Above]]];

RandomLesson[] := With[{id = RandomChoice[Intersection[grade8, Keys[topicExamples]]]},
   <|"知识点" -> topics[id, "name"], "章节" -> topics[id, "chapter"], "例题" -> examples[RandomChoice[topicExamples[id]]]|>];

TextbookPage[exampleID_String] := TextbookPage[volumeOf[exampleID], examples[exampleID, "page"]];
TextbookPage[volume_String, page_Integer] := With[{pdf = textbookPDF[volume]},
   If[pdf === None, "没有找到教材：请把八年级" <> volume <> "册的 PDF 放进 grade8_math 文件夹", First@Import[pdf, {"PDF", "PageImages", {page}}]]];

FindResources::index = "缺少 Demonstrations 索引 `1`，只能查已缓存的内容。";
FindResources::offline = "ResourceSearch 没有返回结果集，本次查询未缓存：`1`";
FindResources[query_String] := Module[
   {key = ToLowerCase@StringTrim[query], file = dataFile["resource_cache.json"], cache, words, found, demos},
   cache = If[FileExistsQ[file], Import[file, "RawJSON"], <||>];
   If[! KeyExistsQ[cache, key],
    If[! FileExistsQ[dataFile["demonstrations.wxf"]], Message[FindResources::index, dataFile["demonstrations.wxf"]]; Return[$Failed, Module]];
    found = ResourceSearch[key, MaxItems -> 10];
    If[Head[found] =!= Dataset, Message[FindResources::offline, key]; Return[$Failed, Module]];
    words = StringSplit[key];
    demos = Select[Import[dataFile["demonstrations.wxf"]],
      Function[d, AllTrue[words, StringContainsQ[StringRiffle[Flatten[{d["Name"], d["Keywords"], d["Caption"]}]], #, IgnoreCase -> True] &]]];
    demos = TakeLargestBy[demos, Function[d, Count[words, w_ /; StringContainsQ[d["Name"], w, IgnoreCase -> True]]], UpTo[10]];
    cache[key] = <|"date" -> DateString["ISODate"], "results" -> Join[
        <|"Type" -> ToString[#ResourceType], "Name" -> #Name, "Description" -> #Description,
           "URL" -> First[#DocumentationLink, ""]|> & /@ Normal[found],
        <|"Type" -> "Demonstration", "Name" -> #Name, "Description" -> #Caption, "URL" -> #URL|> & /@ demos]|>;
    Export[file, cache, "JSON"]];
   Dataset[cache[key, "results"]]];
