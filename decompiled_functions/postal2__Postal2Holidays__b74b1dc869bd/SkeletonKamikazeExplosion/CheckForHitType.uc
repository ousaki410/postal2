Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonKamikazeExplosion.CheckForHitType'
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
