Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHScrollbar.CheckRange'
function CheckRange()
{
	// End:0x1D
	if(__NFUN_176__(pos, MinPos))
	{
		pos = MinPos;		
	}
	else
	{
		// End:0x37
		if(__NFUN_177__(pos, MaxPos))
		{
			pos = MaxPos;
		}
	}
	bDisabled = __NFUN_178__(MaxPos, MinPos);
	LeftButton.bDisabled = bDisabled;
	RightButton.bDisabled = bDisabled;
	// End:0x8D
	if(bDisabled)
	{
		pos = 0.0000000;		
	}
	else
	{
		ThumbStart = __NFUN_172__(__NFUN_171__(__NFUN_175__(pos, MinPos), __NFUN_175__(WinWidth, __NFUN_171__(float(2), LookAndFeel.Size_ScrollbarButtonHeight))), __NFUN_175__(__NFUN_174__(MaxPos, MaxVisible), MinPos));
		ThumbWidth = __NFUN_172__(__NFUN_171__(MaxVisible, __NFUN_175__(WinWidth, __NFUN_171__(float(2), LookAndFeel.Size_ScrollbarButtonHeight))), __NFUN_175__(__NFUN_174__(MaxPos, MaxVisible), MinPos));
		// End:0x13A
		if(__NFUN_176__(ThumbWidth, LookAndFeel.Size_MinScrollbarHeight))
		{
			ThumbWidth = LookAndFeel.Size_MinScrollbarHeight;
		}
		// End:0x18E
		if(__NFUN_177__(__NFUN_174__(ThumbWidth, ThumbStart), __NFUN_175__(WinWidth, __NFUN_171__(float(2), LookAndFeel.Size_ScrollbarButtonHeight))))
		{
			ThumbStart = __NFUN_175__(__NFUN_175__(WinWidth, __NFUN_171__(float(2), LookAndFeel.Size_ScrollbarButtonHeight)), ThumbWidth);
		}
		ThumbStart = __NFUN_174__(ThumbStart, LookAndFeel.Size_ScrollbarButtonHeight);
	}
	return;
}
