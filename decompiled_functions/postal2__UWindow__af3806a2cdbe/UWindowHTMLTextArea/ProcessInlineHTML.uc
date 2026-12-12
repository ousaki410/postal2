Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHTMLTextArea.ProcessInlineHTML'
function ProcessInlineHTML()
{
	local string HTML;

	// End:0x0E
	if(__NFUN_122__(HTML, ""))
	{
		return;
	}
	switch(GetTag(HTML))
	{
		// End:0x32
		case "H1":
			CurrentStyle.bHeading = true;
			// End:0x217
			break;
		// End:0x4A
		case "/H1":
			CurrentStyle.bHeading = false;
			// End:0x217
			break;
		// End:0xCE
		case "FONT":
			temp = GetOption(HTML, "COLOR=");
			// End:0x8E
			if(__NFUN_123__(temp, ""))
			{
				CurrentStyle.TextColor = ParseColor(temp);
			}
			temp = GetOption(HTML, "BGCOLOR=");
			// End:0xCB
			if(__NFUN_123__(temp, ""))
			{
				CurrentStyle.BGColor = ParseColor(temp);
			}
			// End:0x217
			break;
		// End:0xFB
		case "/FONT":
			CurrentStyle.TextColor = TextColor;
			CurrentStyle.BGColor = BGColor;
			// End:0x217
			break;
		// End:0x111
		case "B":
			CurrentStyle.bBold = true;
			// End:0x217
			break;
		// End:0x128
		case "/B":
			CurrentStyle.bBold = false;
			// End:0x217
			break;
		// End:0x13E
		case "U":
			CurrentStyle.bUnderline = true;
			// End:0x217
			break;
		// End:0x155
		case "/U":
			CurrentStyle.bUnderline = false;
			// End:0x217
			break;
		// End:0x188
		case "A":
			CurrentStyle.bLink = true;
			CurrentStyle.LinkDestination = GetOption(HTML, "HREF=");
			// End:0x217
			break;
		// End:0x1AC
		case "/A":
			CurrentStyle.bLink = false;
			CurrentStyle.LinkDestination = "";
			// End:0x217
			break;
		// End:0x1C5
		case "NOBR":
			CurrentStyle.bNoBR = true;
			// End:0x217
			break;
		// End:0x1DF
		case "/NOBR":
			CurrentStyle.bNoBR = false;
			// End:0x217
			break;
		// End:0x1F9
		case "BLINK":
			CurrentStyle.bBlink = true;
			// End:0x217
			break;
		// End:0x214
		case "/BLINK":
			CurrentStyle.bBlink = false;
			// End:0x217
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
