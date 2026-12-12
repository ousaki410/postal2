Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2InventorySelector.SetupSelector'
function SetupSelector()
{
	local bool bForced;

	blank.R = 0;
	blank.G = 0;
	blank.B = 0;
	blank.A = 0;
	// End:0x4C
	if(__NFUN_130__(bReady, __NFUN_129__(bForced)))
	{
		return;
	}
	// End:0x5B
	if(bDefault)
	{
		DefaultSelector();
	}
	// End:0x8A
	if(__NFUN_129__(FancyFont))
	{
		InvInfoFont = oldInvInfoFont;
		RowHeaderFont = oldRowHeaderFont;
		InvCountFont = oldInvCountFont;		
	}
	else
	{
		InvInfoFont = default.InvInfoFont;
		RowHeaderFont = default.RowHeaderFont;
		InvCountFont = default.InvCountFont;
	}
	// End:0xC1
	if(__NFUN_119__(MyLeftArrow, none))
	{
		LeftArrow = MyLeftArrow;
	}
	// End:0xD7
	if(__NFUN_119__(MyRightArrow, none))
	{
		RightArrow = MyRightArrow;
	}
	// End:0xF4
	if(MyBackgroundColor != blank)
	{
		BackgroundColor = MyBackgroundColor;
	}
	// End:0x111
	if(MySelectedColor != blank)
	{
		SelectedColor = MySelectedColor;
	}
	// End:0x12E
	if(MyBorderColor != blank)
	{
		BorderColor = MyBorderColor;
	}
	// End:0x14B
	if(MyLockedArrowColor != blank)
	{
		LockedArrowColor = MyLockedArrowColor;
	}
	// End:0x168
	if(MyUnlockedArrowColor != blank)
	{
		UnlockedArrowColor = MyUnlockedArrowColor;
	}
	bReady = true;
	return;
}
