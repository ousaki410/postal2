Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPosFeeder.InitFlow'
function InitFlow()
{
	local int i;

	super.InitFlow();
	// End:0x1F
	if(__NFUN_151__(ArcPos.Length, 0))
	{
		ArcPos.Remove(0, ArcPos.Length);
	}
	// End:0x38
	if(__NFUN_151__(ArcVel.Length, 0))
	{
		ArcVel.Remove(0, ArcVel.Length);
	}
	ArcPos.Insert(0, ArcMax);
	ArcVel.Insert(0, ArcMax);
	i = 0;
	J0x57:

	// End:0x82 [Loop If]
	if(__NFUN_150__(i, ArcPos.Length))
	{
		ArcPos[i] = Location;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x57;
	}
	return;
}
