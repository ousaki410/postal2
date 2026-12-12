Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EUtils.GetCanvasScale'
static final function GetCanvasScale()
{
	local @NULL PC;

	GetClientResolution(PC, V);
	// End:0x31
	if(__NFUN_180__(YH, float(0)))
	{
		return __NFUN_172__(V.Y, float(768));
	}
	return __NFUN_172__(V.Y, YH);
	return;
}
