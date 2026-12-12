Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHSliderControl.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super.BeforePaint(C, X, Y);
	TextSize(C, Text, W, H);
	// End:0x58
	if(bDisplayVal)
	{
		TextSize(C, __NFUN_112__(" ", GetValText()), fValW, fValH);
	}
	switch(Align)
	{
		// End:0xA4
		case 0:
			SliderDrawX = __NFUN_175__(__NFUN_175__(WinWidth, SliderWidth), __NFUN_171__(TrackWidth, 0.5000000));
			TextX = 0.0000000;
			ValX = __NFUN_175__(SliderDrawX, fValW);
			// End:0x136
			break;
		// End:0xDB
		case 1:
			SliderDrawX = 0.0000000;
			TextX = __NFUN_175__(WinWidth, W);
			ValX = __NFUN_174__(SliderDrawX, SliderWidth);
			// End:0x136
			break;
		// End:0x133
		case 2:
			SliderDrawX = __NFUN_172__(__NFUN_175__(WinWidth, __NFUN_174__(fValW, SliderWidth)), float(2));
			TextX = __NFUN_172__(__NFUN_175__(WinWidth, __NFUN_174__(W, fValW)), float(2));
			ValX = __NFUN_175__(SliderDrawX, fValW);
			// End:0x136
			break;
		// End:0xFFFF
		default:
			break;
	}
	SliderDrawY = __NFUN_172__(__NFUN_175__(WinHeight, float(2)), float(2));
	TextY = __NFUN_172__(__NFUN_175__(WinHeight, H), float(2));
	ValY = TextY;
	TrackStart = __NFUN_175__(__NFUN_174__(SliderDrawX, __NFUN_171__(SliderWidth, __NFUN_172__(__NFUN_175__(Value, MinValue), __NFUN_175__(MaxValue, MinValue)))), __NFUN_172__(TrackWidth, float(2)));
	return;
}
