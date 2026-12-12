Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHTMLTextArea.WrapRow'
function WrapRow()
{
	local @NULL C;

	super.WrapRow(C, L);
	R = UWindowHTMLTextRow(L);
	J0x20:

	// End:0x188 [Loop If]
	if(__NFUN_130__(__NFUN_119__(R, none), __NFUN_132__(__NFUN_114__(R, L), __NFUN_114__(R.WrapParent, L))))
	{
		R.DisplayString = "";
		R.StyleString = "";
		CurrentStyle = R.StartStyle;
		Input = R.Text;
		J0xA0:

		// End:0x16C [Loop If]
		if(__NFUN_123__(Input, ""))
		{
			ParseHTML(Input, LeftText, HTML, RightText);
			// End:0x13E
			if(__NFUN_132__(__NFUN_123__(LeftText, ""), __NFUN_122__(R.DisplayString, "")))
			{
				R.DisplayString = __NFUN_112__(R.DisplayString, LeftText);
				R.StyleString = __NFUN_112__(R.StyleString, WriteStyleText(CurrentStyle, __NFUN_125__(LeftText)));
			}
			ProcessInlineHTML(HTML, CurrentStyle);
			SetCanvasStyle(C, CurrentStyle);
			Input = RightText;
			// [Loop Continue]
			goto J0xA0;
		}
		R = UWindowHTMLTextRow(R.Next);
		// [Loop Continue]
		goto J0x20;
	}
	return;
}
