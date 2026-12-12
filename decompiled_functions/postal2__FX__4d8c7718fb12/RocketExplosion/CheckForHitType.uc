Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.RocketExplosion.CheckForHitType'
simulated function CheckForHitType()
{
	local @NULL Other;

	// End:0x38
	if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), Class'Postal2Game.P2Player'.static.BloodMode()))
	{
		Emitters[2].Disabled = false;
	}
	return;
}
