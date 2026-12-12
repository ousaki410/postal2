Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowTabControlTabArea.Paint'
function Paint()
{
	local @NULL C;

	t = GetEntryLevel().TimeSeconds;
	// End:0x63
	if(__NFUN_176__(UnFlashTime, t))
	{
		bFlashShown = __NFUN_129__(bFlashShown);
		// End:0x51
		if(bFlashShown)
		{
			UnFlashTime = __NFUN_174__(t, 0.5000000);			
		}
		else
		{
			UnFlashTime = __NFUN_174__(t, 0.3000000);
		}
	}
	Row = 0;
	J0x6A:

	// End:0x16D [Loop If]
	if(__NFUN_150__(Row, TabRows))
	{
		Count = 0;
		i = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
		J0xA7:

		// End:0x163 [Loop If]
		if(__NFUN_119__(i, none))
		{
			// End:0xCB
			if(__NFUN_150__(Count, TabOffset))
			{
				__NFUN_165__(Count);				
			}
			else
			{
				// End:0x147
				if(__NFUN_154__(i.RowNumber, Row))
				{
					DrawItem(C, i, i.TabLeft, i.TabTop, i.TabWidth, i.TabHeight, __NFUN_132__(__NFUN_129__(i.bFlash), bFlashShown));
				}
			}
			i = UWindowTabControlItem(i.Next);
			// [Loop Continue]
			goto J0xA7;
		}
		__NFUN_165__(Row);
		// [Loop Continue]
		goto J0x6A;
	}
	return;
}
