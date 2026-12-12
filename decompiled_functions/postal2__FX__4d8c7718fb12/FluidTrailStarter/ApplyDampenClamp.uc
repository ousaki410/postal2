Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrailStarter.ApplyDampenClamp'
function ApplyDampenClamp()
{
	local float vx;

	// End:0x55
	if(__NFUN_177__(vx, float(0)))
	{
		__NFUN_185__(vx, cx);
		// End:0x38
		if(__NFUN_176__(vx, Min))
		{
			vx = 0.0000000;
			return;			
		}
		else
		{
			// End:0x52
			if(__NFUN_177__(vx, Max))
			{
				vx = Max;
			}
		}		
	}
	else
	{
		__NFUN_184__(vx, cx);
		// End:0x82
		if(__NFUN_177__(vx, __NFUN_169__(Min)))
		{
			vx = 0.0000000;
			return;			
		}
		else
		{
			// End:0xA0
			if(__NFUN_176__(vx, __NFUN_169__(Max)))
			{
				vx = __NFUN_169__(Max);
			}
		}
	}
	MinCapped = 0;
	return;
}
