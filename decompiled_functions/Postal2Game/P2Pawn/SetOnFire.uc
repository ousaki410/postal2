Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.SetOnFire'
function SetOnFire()
{
	local @NULL Doer;

	// End:0x5B
	if(__NFUN_114__(MyBodyFire, none))
	{
		tfire = __NFUN_278__(Class'Postal2Game.FireTorsoEmitter', self,, Location);
		tfire.SetPawns(self, Doer);
		tfire.SetFireType(bIsNapalm);
		super.SetOnFire(Doer, bIsNapalm);
	}
	return;
}
