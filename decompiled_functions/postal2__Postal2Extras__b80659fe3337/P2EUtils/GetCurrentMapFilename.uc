Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EUtils.GetCurrentMapFilename'
static final function GetCurrentMapFilename()
{
	local @NULL PC;

	// End:0x29
	if(__NFUN_132__(__NFUN_114__(PC, none), __NFUN_114__(Viewport(PC.Player), none)))
	{
		return "";
	}
	S = string(PC);
	return __NFUN_128__(S, __NFUN_126__(S, "."));
	return;
}
