Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowDynamicTextArea.WrapRow'
function WrapRow()
{
	local @NULL C;

	// End:0x56
	if(__NFUN_180__(WrapWidth, float(0)))
	{
		// End:0x48
		if(__NFUN_132__(VertSB.bWindowVisible, bAutoScrollbar))
		{
			MaxWidth = __NFUN_175__(WinWidth, VertSB.WinWidth);			
		}
		else
		{
			MaxWidth = WinWidth;
		}		
	}
	else
	{
		MaxWidth = WrapWidth;
	}
	L.bRowDirty = false;
	N = UWindowDynamicTextRow(L.Next);
	// End:0xD1
	if(__NFUN_132__(__NFUN_114__(N, none), __NFUN_119__(N.WrapParent, L)))
	{
		// End:0xD1
		if(__NFUN_154__(GetWrapPos(C, L, MaxWidth), -1))
		{
			return;
		}
	}
	RemoveWrap(L);
	CurrentRow = L;
	J0xE7:

	// End:0x131 [Loop If]
	if(true)
	{
		WrapPos = GetWrapPos(C, CurrentRow, MaxWidth);
		// End:0x118
		if(__NFUN_154__(WrapPos, -1))
		{
			// [Explicit Break]
			goto J0x131;
		}
		CurrentRow = SplitRowAt(CurrentRow, WrapPos);
		// [Loop Continue]
		goto J0xE7;
	}
	J0x131:

	return;
}
