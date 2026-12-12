Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EUtils.GetClientResolution'
static final function GetClientResolution()
{
	local @NULL PC;

	Res.X = 0.0000000;
	Res.Y = 0.0000000;
	// End:0x2D
	if(__NFUN_114__(PC, none))
	{
		return;
	}
	S = PC.ConsoleCommand("GETCURRENTRES");
	i = __NFUN_126__(S, "x");
	Res.X = float(__NFUN_128__(S, i));
	Res.Y = float(__NFUN_127__(S, __NFUN_146__(i, 1)));
	return;
}
