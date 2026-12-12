Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EUtils.UnsetDrawingRegion'
static final function UnsetDrawingRegion()
{
	local @NULL C;

	// End:0x0E
	if(__NFUN_154__(default.DrawRegionStack.Length, 0))
	{
		return false;
	}
	i = __NFUN_147__(default.DrawRegionStack.Length, 1);
	C.OrgX = float(default.DrawRegionStack[i].X);
	C.OrgY = float(default.DrawRegionStack[i].Y);
	C.ClipX = float(default.DrawRegionStack[i].W);
	C.ClipY = float(default.DrawRegionStack[i].H);
	default.DrawRegionStack.Remove(i, 1);
	return true;
	return;
}
