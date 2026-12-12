Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonControllerZombie.RampDifficulty'
function RampDifficulty()
{
	local float gamediff;

	gamediff = P2GameInfo(Level.Game).GetGameDifficulty();
	diffoffset = P2GameInfo(Level.Game).GetDifficultyOffset();
	// End:0x70
	if(__NFUN_119__(SkeletonBase(Pawn), none))
	{
		__NFUN_184__(diffoffset, SkeletonBase(Pawn).GenDifficultyMod);
	}
	// End:0xB6
	if(__NFUN_181__(diffoffset, float(0)))
	{
		__NFUN_184__(ZPawn.GenAnimSpeed, __NFUN_171__(diffoffset, 0.0900000));
		ZPawn.DefAnimSpeed = ZPawn.GenAnimSpeed;
	}
	return;
}
