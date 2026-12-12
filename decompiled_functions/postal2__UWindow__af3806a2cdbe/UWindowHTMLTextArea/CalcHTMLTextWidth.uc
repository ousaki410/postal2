Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHTMLTextArea.CalcHTMLTextWidth'
function CalcHTMLTextWidth()
{
	local @NULL C;

	width = 0.0000000;
	Input = Text;
	J0x16:

	// End:0x90 [Loop If]
	if(__NFUN_123__(Input, ""))
	{
		ParseHTML(Input, LeftText, HTML, RightText);
		SetCanvasStyle(C, CurrentStyle);
		TextAreaTextSize(C, LeftText, W, H);
		__NFUN_184__(width, W);
		ProcessInlineHTML(HTML, CurrentStyle);
		Input = RightText;
		// [Loop Continue]
		goto J0x16;
	}
	return width;
	return;
}
