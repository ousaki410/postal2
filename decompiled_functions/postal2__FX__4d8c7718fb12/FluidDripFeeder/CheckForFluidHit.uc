Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidDripFeeder.CheckForFluidHit'
function CheckForFluidHit()
{
	local @NULL StartLoc;

	// End:0x47
	if(__NFUN_130__(__NFUN_177__(HitNormal.Z, 0.1000000), __NFUN_176__(HitNormal.Z, 1.0000000)))
	{
		HandleStarter(GroundHit, HitNormal, HitVel, DeltaTime);		
	}
	else
	{
		HandlePuddle(GroundHit, HitNormal, DeltaTime);
	}
	return;
}
