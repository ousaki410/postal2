Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:388 Names Offset:64 Exports Count:799 Exports Offset:57079 Imports Count:17 Imports Offset:56927
GUID:DC90201245F52505F48B139058777584
Generations Count:1
Performing command: 'obj decompile Core.Object.RotatorSpringInterp'
static final function RotatorSpringInterp()
{
	local @NULL Dest;

	// End:0x18
	if(__NFUN_180__(SpringConst, float(0)))
	{
		SpringConst = 2048.0000000;
	}
	ScrollDelta = __NFUN_317__(Dest, Current);
	ScrollAccel = __NFUN_288__(SpringConst, ScrollDelta);
	ScrollVel = __NFUN_287__(ScrollAccel, Delta);
	return __NFUN_316__(Current, __NFUN_287__(ScrollVel, Delta));
	return;
}
