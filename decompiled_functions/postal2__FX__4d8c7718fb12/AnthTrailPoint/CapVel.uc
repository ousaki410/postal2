Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.AnthTrailPoint.CapVel'
function CapVel()
{
	local float vx;

	// End:0x1D
	if(__NFUN_177__(vx, vmax))
	{
		vx = vmax;		
	}
	else
	{
		// End:0x3B
		if(__NFUN_176__(vx, __NFUN_169__(vmax)))
		{
			vx = __NFUN_169__(vmax);
		}
	}
	return;
}
