Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.xRotatorSpringInterpFixed'
static final function xRotatorSpringInterpFixed()
{
	local @NULL Dest;

	// End:0x18
	if(__NFUN_180__(SpringConst, float(0)))
	{
		SpringConst = 2048.0000000;
	}
	ScrollDelta = Normalize(__NFUN_317__(Dest, Current));
	ScrollAccel = __NFUN_288__(SpringConst, ScrollDelta);
	ScrollVel = __NFUN_287__(ScrollAccel, Delta);
	return __NFUN_316__(Current, __NFUN_287__(ScrollVel, Delta));
	return;
}
