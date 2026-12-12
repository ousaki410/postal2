Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.RestingFormation.GetLocationFor'
function GetLocationFor()
{
	local int pos;

	center = SquadAI(Owner).FormationCenter();
	// End:0x39
	if(__NFUN_114__(center, none))
	{
		center = B.Pawn;
	}
	__NFUN_229__(SquadAI(Owner).GetFacingRotation(), X, Y, Z);
	Loc = __NFUN_215__(__NFUN_215__(center.Location, __NFUN_213__(offset[pos].X, X)), __NFUN_213__(offset[pos].Y, Y));
	return Loc;
	return;
}
