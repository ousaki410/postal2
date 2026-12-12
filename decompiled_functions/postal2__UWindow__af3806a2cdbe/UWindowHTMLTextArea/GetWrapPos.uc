Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHTMLTextArea.GetWrapPos'
function GetWrapPos()
{
	local @NULL C;

	CurrentStyle = UWindowHTMLTextRow(L).StartStyle;
	// End:0x47
	if(__NFUN_178__(CalcHTMLTextWidth(C, L.Text, CurrentStyle), MaxWidth))
	{
		return -1;
	}
	Input = L.Text;
	WordsThisRow = 0;
	LineWidth = 0.0000000;
	WrapPos = 0;
	NextWord = "";
	CurrentStyle = UWindowHTMLTextRow(L).StartStyle;
	J0x95:

	// End:0x13E [Loop If]
	if(__NFUN_132__(__NFUN_123__(Input, ""), __NFUN_123__(NextWord, "")))
	{
		// End:0xE6
		if(__NFUN_122__(NextWord, ""))
		{
			RemoveNextWord(Input, NextWord);
			NextWordWidth = CalcHTMLTextWidth(C, NextWord, CurrentStyle);
		}
		// End:0x112
		if(__NFUN_130__(__NFUN_151__(WordsThisRow, 0), __NFUN_177__(__NFUN_174__(LineWidth, NextWordWidth), MaxWidth)))
		{
			return WrapPos;			
		}
		else
		{
			__NFUN_161__(WrapPos, __NFUN_125__(NextWord));
			__NFUN_184__(LineWidth, NextWordWidth);
			NextWord = "";
			__NFUN_165__(WordsThisRow);
		}
		// [Loop Continue]
		goto J0x95;
	}
	return -1;
	return;
}
