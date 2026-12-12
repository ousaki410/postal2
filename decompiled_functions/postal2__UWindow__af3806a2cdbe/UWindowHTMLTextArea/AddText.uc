Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHTMLTextArea.AddText'
function AddText()
{
	local string NewLine;

	// End:0xB4
	if(__NFUN_114__(List.Last, List))
	{
		CurrentStyle.BulletLevel = 0;
		CurrentStyle.LinkDestination = "";
		CurrentStyle.TextColor = TextColor;
		CurrentStyle.BGColor = BGColor;
		CurrentStyle.bCenter = bHCenter;
		CurrentStyle.bLink = false;
		CurrentStyle.bUnderline = false;
		CurrentStyle.bNoBR = false;
		CurrentStyle.bHeading = false;
		CurrentStyle.bBold = false;
		CurrentStyle.bBlink = false;		
	}
	else
	{
		CurrentStyle = UWindowHTMLTextRow(List.Last).EndStyle;
	}
	StartStyle = CurrentStyle;
	i = __NFUN_126__(NewLine, "\\n");
	J0xF2:

	// End:0x141 [Loop If]
	if(__NFUN_155__(i, -1))
	{
		NewLine = __NFUN_112__(__NFUN_112__(__NFUN_128__(NewLine, i), "<br>"), __NFUN_127__(NewLine, __NFUN_146__(i, 2)));
		i = __NFUN_126__(NewLine, "\\n");
		// [Loop Continue]
		goto J0xF2;
	}
	Input = NewLine;
	Output = "";
	J0x154:

	// End:0x8E9 [Loop If]
	if(__NFUN_123__(Input, ""))
	{
		ParseHTML(Input, LeftText, HTML, RightText);
		switch(GetTag(HTML))
		{
			// End:0x240
			case "P":
				// End:0x1F2
				if(__NFUN_123__(__NFUN_112__(Output, LeftText), ""))
				{
					L = super.AddText(__NFUN_112__(Output, LeftText));
					Output = "";
					UWindowHTMLTextRow(L).StartStyle = StartStyle;
					UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
				}
				StartStyle = CurrentStyle;
				L = super.AddText("");
				UWindowHTMLTextRow(L).StartStyle = StartStyle;
				UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
				// End:0x8DB
				break;
			// End:0x2A7
			case "BR":
				L = super.AddText(__NFUN_112__(Output, LeftText));
				Output = "";
				UWindowHTMLTextRow(L).StartStyle = StartStyle;
				UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
				StartStyle = CurrentStyle;
				// End:0x8DB
				break;
			// End:0x3CD
			case "BODY":
				temp = GetOption(HTML, "BGCOLOR=");
				// End:0x308
				if(__NFUN_123__(temp, ""))
				{
					BGColor = ParseColor(temp);
					CurrentStyle.BGColor = BGColor;
					StartStyle.BGColor = BGColor;
				}
				temp = GetOption(HTML, "LINK=");
				// End:0x33D
				if(__NFUN_123__(temp, ""))
				{
					LinkColor = ParseColor(temp);
				}
				temp = GetOption(HTML, "ALINK=");
				// End:0x373
				if(__NFUN_123__(temp, ""))
				{
					ALinkColor = ParseColor(temp);
				}
				temp = GetOption(HTML, "TEXT=");
				// End:0x3B8
				if(__NFUN_123__(temp, ""))
				{
					TextColor = ParseColor(temp);
					CurrentStyle.TextColor = TextColor;
				}
				Output = __NFUN_112__(Output, LeftText);
				// End:0x8DB
				break;
			// End:0x458
			case "CENTER":
				// End:0x43D
				if(__NFUN_123__(__NFUN_112__(Output, LeftText), ""))
				{
					L = super.AddText(__NFUN_112__(Output, LeftText));
					Output = "";
					UWindowHTMLTextRow(L).StartStyle = StartStyle;
					UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
				}
				CurrentStyle.bCenter = true;
				StartStyle = CurrentStyle;
				// End:0x8DB
				break;
			// End:0x4D1
			case "/CENTER":
				L = super.AddText(__NFUN_112__(Output, LeftText));
				Output = "";
				UWindowHTMLTextRow(L).StartStyle = StartStyle;
				UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
				CurrentStyle.bCenter = false;
				StartStyle = CurrentStyle;
				// End:0x8DB
				break;
			// End:0x558
			case "H1":
				// End:0x53D
				if(__NFUN_123__(__NFUN_112__(Output, LeftText), ""))
				{
					L = super.AddText(__NFUN_112__(Output, LeftText));
					Output = "";
					UWindowHTMLTextRow(L).StartStyle = StartStyle;
					UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
				}
				CurrentStyle.bHeading = true;
				StartStyle = CurrentStyle;
				// End:0x8DB
				break;
			// End:0x5CD
			case "/H1":
				L = super.AddText(__NFUN_112__(Output, LeftText));
				Output = "";
				UWindowHTMLTextRow(L).StartStyle = StartStyle;
				UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
				CurrentStyle.bHeading = false;
				StartStyle = CurrentStyle;
				// End:0x8DB
				break;
			// End:0x66A
			case "FONT":
				Output = __NFUN_112__(__NFUN_112__(Output, LeftText), HTML);
				temp = GetOption(HTML, "COLOR=");
				// End:0x62A
				if(__NFUN_123__(temp, ""))
				{
					CurrentStyle.TextColor = ParseColor(temp);
				}
				temp = GetOption(HTML, "BGCOLOR=");
				// End:0x667
				if(__NFUN_123__(temp, ""))
				{
					CurrentStyle.BGColor = ParseColor(temp);
				}
				// End:0x8DB
				break;
			// End:0x6B0
			case "/FONT":
				Output = __NFUN_112__(__NFUN_112__(Output, LeftText), HTML);
				CurrentStyle.TextColor = TextColor;
				CurrentStyle.BGColor = BGColor;
				// End:0x8DB
				break;
			// End:0x6DF
			case "B":
				Output = __NFUN_112__(__NFUN_112__(Output, LeftText), HTML);
				CurrentStyle.bBold = true;
				// End:0x8DB
				break;
			// End:0x70F
			case "/B":
				Output = __NFUN_112__(__NFUN_112__(Output, LeftText), HTML);
				CurrentStyle.bBold = false;
				// End:0x8DB
				break;
			// End:0x73E
			case "U":
				Output = __NFUN_112__(__NFUN_112__(Output, LeftText), HTML);
				CurrentStyle.bUnderline = true;
				// End:0x8DB
				break;
			// End:0x76E
			case "/U":
				Output = __NFUN_112__(__NFUN_112__(Output, LeftText), HTML);
				CurrentStyle.bUnderline = false;
				// End:0x8DB
				break;
			// End:0x7BA
			case "A":
				Output = __NFUN_112__(__NFUN_112__(Output, LeftText), HTML);
				CurrentStyle.bLink = true;
				CurrentStyle.LinkDestination = GetOption(HTML, "HREF=");
				// End:0x8DB
				break;
			// End:0x7F7
			case "/A":
				Output = __NFUN_112__(__NFUN_112__(Output, LeftText), HTML);
				CurrentStyle.bLink = false;
				CurrentStyle.LinkDestination = "";
				// End:0x8DB
				break;
			// End:0x829
			case "NOBR":
				Output = __NFUN_112__(__NFUN_112__(Output, LeftText), HTML);
				CurrentStyle.bNoBR = true;
				// End:0x8DB
				break;
			// End:0x85C
			case "/NOBR":
				Output = __NFUN_112__(__NFUN_112__(Output, LeftText), HTML);
				CurrentStyle.bNoBR = false;
				// End:0x8DB
				break;
			// End:0x88F
			case "BLINK":
				Output = __NFUN_112__(__NFUN_112__(Output, LeftText), HTML);
				CurrentStyle.bBlink = true;
				// End:0x8DB
				break;
			// End:0x8C3
			case "/BLINK":
				Output = __NFUN_112__(__NFUN_112__(Output, LeftText), HTML);
				CurrentStyle.bBlink = false;
				// End:0x8DB
				break;
			// End:0xFFFF
			default:
				Output = __NFUN_112__(Output, LeftText);
				// End:0x8DB
				break;
				break;
		}
		Input = RightText;
		// [Loop Continue]
		goto J0x154;
	}
	L = super.AddText(Output);
	UWindowHTMLTextRow(L).StartStyle = StartStyle;
	UWindowHTMLTextRow(L).EndStyle = CurrentStyle;
	return L;
	return;
}
