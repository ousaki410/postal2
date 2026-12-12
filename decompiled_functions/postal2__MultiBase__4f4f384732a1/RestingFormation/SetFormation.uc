Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.RestingFormation.SetFormation'
function SetFormation()
{
	local @NULL B;

	center = SquadAI(Owner).FormationCenter();
	// End:0x39
	if(__NFUN_114__(center, none))
	{
		center = B.Pawn;
	}
	// End:0xE2
	if(__NFUN_132__(__NFUN_114__(Occupant[pos], none), __NFUN_129__(Occupant[pos].Formation())))
	{
		// End:0xC4
		if(bFullCheck)
		{
			HitActor = __NFUN_277__(HitLocation, HitNormal, center.Location, GetLocationFor(pos, B), false);
			// End:0xC4
			if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_176__(HitNormal.Z, 0.7000000)))
			{
				return false;
			}
		}
		LeaveFormation(B);
		Occupant[pos] = B;
		return true;
	}
	return;
}
